import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/client_request.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';

class ClientRequestsRepository {
  final SupabaseClient _supabase;

  // the client can be injected (tests), otherwise we use the global one
  ClientRequestsRepository({SupabaseClient? supabase})
    : _supabase = supabase ?? Supabase.instance.client;

  /// Loads the client's orders together with the issue, the provider and the
  /// category in one query. It uses these foreign keys: orders_issue_id_fkey,
  /// orders_provider_id_fkey and orders_category_id_fkey.
  Future<List<ClientRequest>> loadRequests(String customerId) async {
    List<dynamic> rows;
    try {
      // issue / provider / category are aliases for the joined tables
      rows = await _supabase
          .from('orders')
          .select(
            '*, '
            'issue:issues(request_code, title, description, time_slot, visit_date), '
            'provider:providers(name), '
            'category:categories(name)',
          )
          .eq('user_id', customerId)
          .order('created_at', ascending: false);
    } on PostgrestException {
      // if PostgREST can't resolve the relations for some reason, load the
      // orders alone so the screen is not empty
      rows = await _supabase
          .from('orders')
          .select('*')
          .eq('user_id', customerId)
          .order('created_at', ascending: false);
    }

    // convert every raw row to a ClientRequest
    return rows
        .map((row) => ClientRequest.fromMap(Map<String, dynamic>.from(row)))
        .toList();
  }

  // edit: the db function only updates orders that are still pending
  Future<void> updatePendingRequest({
    required String orderId,
    required String address,
    required String description,
    required DateTime visitDate,
    required String timeSlot,
    required DateTime scheduledAt,
  }) async {
    // the date column expects yyyy-MM-dd
    final dateValue =
        '${visitDate.year.toString().padLeft(4, '0')}-${visitDate.month.toString().padLeft(2, '0')}-${visitDate.day.toString().padLeft(2, '0')}';
    final result = await _supabase.rpc(
      'update_pending_service_request',
      params: {
        'p_order_id': orderId,
        'p_address': address,
        'p_description': description,
        'p_visit_date': dateValue,
        'p_time_slot': timeSlot,
        'p_scheduled_at': scheduledAt.toIso8601String(),
      },
    );
    // the function returns true only when the update really happened
    if (result != true) {
      throw PostgrestException(
        message: appL10n.requestUpdateTryAgain,
      );
    }
  }

  // cancel: sets status = cancelled on the order and its issue, nothing is deleted
  Future<void> cancelPendingRequest(String orderId) async {
    final result = await _supabase.rpc(
      'cancel_pending_service_request',
      params: {'p_order_id': orderId},
    );
    // anything else means it was not allowed (for example already accepted)
    if (result != true) {
      throw PostgrestException(
        message: appL10n.requestCancelTryAgain,
      );
    }
  }
}
