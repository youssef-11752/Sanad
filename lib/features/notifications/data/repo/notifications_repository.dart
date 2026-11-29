import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:sanad/features/notifications/data/model/app_notification.dart';

/// All Supabase calls for notifications live here.
/// RLS lets every user read / mark as read ONLY his own rows, and the app can
/// change nothing but `is_read` (see supabase_notifications.sql).
class NotificationsRepository {
  NotificationsRepository({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  Future<List<AppNotification>> fetch(String userId, {int limit = 50}) async {
    final rows = await _client
        .from('notifications')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(limit);
    return rows
        .map((row) => AppNotification.fromMap(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<void> markRead(String id) async {
    await _client.from('notifications').update({'is_read': true}).eq('id', id);
  }

  Future<void> delete(String id) async {
    final deleted = await _client
        .from('notifications')
        .delete()
        .eq('id', id)
        .select('id');
    if (deleted.isEmpty) {
      throw StateError('Notification was not deleted');
    }
  }

  Future<void> markAllRead(String userId) async {
    await _client
        .from('notifications')
        .update({'is_read': true})
        .eq('user_id', userId)
        .eq('is_read', false);
  }

  /// Saves this phone's FCM token for the signed-in user (db function, so a
  /// phone that changes account is moved to the new account).
  Future<void> registerDeviceToken({
    required String token,
    required String platform,
    required String locale,
  }) async {
    await _client.rpc(
      'register_device_token',
      params: {'p_token': token, 'p_platform': platform, 'p_locale': locale},
    );
  }

  Future<void> unregisterDeviceToken(String token) async {
    await _client.rpc('unregister_device_token', params: {'p_token': token});
  }
}
