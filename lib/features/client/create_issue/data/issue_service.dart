import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'models/create_issue_models.dart';

/// All Supabase calls for the create-issue flow live here.
class IssueService {
  IssueService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  // every call below needs the user id, so throw early if nobody is logged in
  String get _uid {
    final id = _client.auth.currentUser?.id;
    if (id == null) throw const AuthException('Not signed in');
    return id;
  }

  /// The signed-in client's own row (RLS only lets them read their own).
  Future<ClientProfile?> fetchMyProfile() async {
    // maybeSingle gives null when there is no row instead of throwing
    final row = await _client
        .from('users')
        .select('full_name, phone, city, region')
        .eq('id', _uid)
        .maybeSingle();
    if (row == null) return null;
    return ClientProfile(
      fullName: (row['full_name'] ?? '') as String,
      phone: row['phone'] as String?,
      city: row['city'] as String?,
      region: row['region'] as String?,
    );
  }

  /// Uploads to bucket `issue-images` under `<uid>/…` and returns public URLs.
  Future<List<String>> uploadPhotos(List<Uint8List> photos) async {
    final uid = _uid;
    // timestamp in the file name so two uploads never have the same path
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final urls = <String>[];
    for (var i = 0; i < photos.length; i++) {
      // every user uploads into his own folder
      final path = '$uid/${stamp}_$i.jpg';
      await _client.storage
          .from('issue-images')
          .uploadBinary(
            path,
            photos[i],
            fileOptions: const FileOptions(contentType: 'image/jpeg'),
          );
      // this url is what gets saved in issues.image_urls
      urls.add(_client.storage.from('issue-images').getPublicUrl(path));
    }
    return urls;
  }

  /// Calls the `create_service_request` function: creates the issue and the
  /// order for the chosen provider in one transaction.
  Future<CreatedRequest> createRequest({
    required CreateIssueArgs args,
    required String description,
    required List<String> imageUrls,
    required String address,
    required String addressDetails,
    required DateTime visitDate,
    required TimeSlot slot,
  }) async {
    // start hour of the chosen slot, saved as UTC in orders.scheduled_at
    final scheduledAt = DateTime(
      visitDate.year,
      visitDate.month,
      visitDate.day,
      slot.startHour,
    ).toUtc();

    // yyyy-MM-dd for the date column
    final visitDateValue =
        '${visitDate.year.toString().padLeft(4, '0')}-${visitDate.month.toString().padLeft(2, '0')}-${visitDate.day.toString().padLeft(2, '0')}';

    // main path: one rpc call creates the issue and the order in one transaction
    try {
      final res = await _client.rpc(
        'create_service_request',
        params: {
          'p_provider_id': args.provider.id,
          'p_category_id': args.categoryId,
          'p_title': args.serviceName,
          'p_description': description,
          'p_image_urls': imageUrls,
          'p_city_id': args.cityId,
          'p_address': address,
          'p_address_details': addressDetails.isEmpty ? null : addressDetails,
          'p_visit_date': visitDateValue,
          'p_time_slot': slot.label,
          'p_scheduled_at': scheduledAt.toIso8601String(),
          'p_price': args.provider.visitFee,
        },
      );

      // check the response before using it
      if (res == null) {
        throw const PostgrestException(
          message: 'create_service_request returned no data',
        );
      }

      // a function that returns a table comes back as a list, take the first row
      final rawRow = res is List ? (res.isEmpty ? null : res.first) : res;
      if (rawRow is! Map) {
        throw const PostgrestException(
          message: 'create_service_request returned an invalid response',
        );
      }
      final row = Map<String, dynamic>.from(rawRow);
      return CreatedRequest(
        issueId: row['issue_id']?.toString() ?? '',
        orderId: row['order_id']?.toString() ?? '',
        // fall back to the order id if no code came back
        requestCode:
            row['request_code']?.toString() ??
            row['order_id']?.toString() ??
            '',
      );
    } catch (rpcError) {
      // fall back only when the function is missing in the db, other errors are real
      final missingFunction =
          rpcError is PostgrestException &&
          (rpcError.code == 'PGRST202' ||
              rpcError.message.contains('create_service_request') ||
              rpcError.message.contains('Could not find the function'));
      if (!missingFunction) rethrow;

      // Compatible fallback for deployments that do not expose the RPC yet.
      return _createRequestDirectly(
        args: args,
        description: description,
        imageUrls: imageUrls,
        address: address,
        visitDateValue: visitDateValue,
        slot: slot,
        scheduledAt: scheduledAt,
      );
    }
  }

  // fallback: insert into issues then orders by hand (not one transaction)
  Future<CreatedRequest> _createRequestDirectly({
    required CreateIssueArgs args,
    required String description,
    required List<String> imageUrls,
    required String address,
    required String visitDateValue,
    required TimeSlot slot,
    required DateTime scheduledAt,
  }) async {
    final uid = _uid;
    // build the issue row, city is optional
    final issuePayload = <String, dynamic>{
      'user_id': uid,
      'provider_id': args.provider.id,
      'category_id': args.categoryId,
      'title': args.serviceName,
      'description': description,
      'image_urls': imageUrls,
      'visit_date': visitDateValue,
      'time_slot': slot.label,
    };
    if (args.cityId != null) {
      issuePayload['city_id'] = args.cityId;
    }

    // select after insert returns the new row so we can read its id and request_code
    final issue = await _client
        .from('issues')
        .insert(issuePayload)
        .select('id, request_code')
        .single();

    final issueId = issue['id']?.toString() ?? '';
    // the order points to the issue through issue_id
    final order = await _client
        .from('orders')
        .insert({
          'user_id': uid,
          'provider_id': args.provider.id,
          'category_id': args.categoryId,
          'issue_id': issueId,
          'status': 'pending',
          'address': address,
          'notes': description,
          'scheduled_at': scheduledAt.toIso8601String(),
          'price': args.provider.visitFee,
        })
        .select('id')
        .single();

    return CreatedRequest(
      issueId: issueId,
      orderId: order['id']?.toString() ?? '',
      requestCode: issue['request_code']?.toString() ?? '',
    );
  }
}
