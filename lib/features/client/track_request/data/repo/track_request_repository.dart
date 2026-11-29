import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:sanad/features/client/client_requests/data/repo/client_requests_repository.dart';

import '../model/tracked_request.dart';

class TrackRequestRepository {
  final SupabaseClient _supabase;
  final ClientRequestsRepository _requests;

  TrackRequestRepository({
    SupabaseClient? supabase,
    ClientRequestsRepository? requests,
  }) : _supabase = supabase ?? Supabase.instance.client,
       _requests = requests ?? ClientRequestsRepository();

  /// Loads one order with its issue, provider, category, the provider phone
  /// and the client's name. Returns null if the order doesn't exist (or isn't his).
  Future<TrackedRequest?> fetch(String orderId) async {
    Map<String, dynamic>? row;
    try {
      row = await _supabase
          .from('orders')
          .select(
            '*, '
            'issue:issues(request_code, title, description, time_slot, visit_date, address, address_details), '
            'provider:providers(name), '
            'category:categories(name)',
          )
          .eq('id', orderId)
          .maybeSingle();
    } on PostgrestException {
      // relations not available -> load the order alone, same idea as the list
      row = await _supabase
          .from('orders')
          .select('*')
          .eq('id', orderId)
          .maybeSingle();
    }
    if (row == null) return null;

    // extra data must never break the screen, so each call is wrapped
    final phone = await _fetchProviderPhone(orderId);
    final clientName = await _fetchClientName();

    return TrackedRequest.fromMap(
      Map<String, dynamic>.from(row),
      clientName: clientName,
      providerPhone: phone,
    );
  }

  // The client can't read other users' rows (RLS), so the phone comes from
  // a security definer function (see sql/get_order_provider_contact.sql).
  Future<String?> _fetchProviderPhone(String orderId) async {
    try {
      final res = await _supabase.rpc(
        'get_order_provider_contact',
        params: {'p_order_id': orderId},
      );
      final first = res is List ? (res.isEmpty ? null : res.first) : res;
      if (first is! Map) return null;
      final phone = first['phone']?.toString().trim();
      return (phone == null || phone.isEmpty) ? null : phone;
    } catch (e) {
      debugPrint('track_request: provider phone not available: $e');
      return null;
    }
  }

  Future<String?> _fetchClientName() async {
    try {
      final uid = _supabase.auth.currentUser?.id;
      if (uid == null) return null;
      final row = await _supabase
          .from('users')
          .select('full_name')
          .eq('id', uid)
          .maybeSingle();
      return row?['full_name']?.toString();
    } catch (e) {
      debugPrint('track_request: client name failed: $e');
      return null;
    }
  }

  // Edit and cancel already exist in the requests repository, we reuse them.
  Future<void> updatePending({
    required String orderId,
    required String address,
    required String description,
    required DateTime visitDate,
    required String timeSlot,
    required DateTime scheduledAt,
  }) => _requests.updatePendingRequest(
    orderId: orderId,
    address: address,
    description: description,
    visitDate: visitDate,
    timeSlot: timeSlot,
    scheduledAt: scheduledAt,
  );

  Future<void> cancelPending(String orderId) =>
      _requests.cancelPendingRequest(orderId);
}
