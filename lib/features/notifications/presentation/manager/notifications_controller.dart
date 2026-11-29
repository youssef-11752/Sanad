import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:sanad/features/notifications/data/model/app_notification.dart';
import 'package:sanad/features/notifications/data/repo/notifications_repository.dart';

/// One shared controller for the signed-in user's notifications (client or
/// provider, same code). It
///   - loads the list,
///   - listens to Supabase Realtime so a new notification appears instantly
///     while the app is open,
///   - keeps the unread counter used by the badge and the settings tile.
///
/// Start it when the main shell opens, stop it on logout.
class NotificationsController extends ChangeNotifier {
  NotificationsController._();

  static final NotificationsController instance = NotificationsController._();

  final NotificationsRepository _repo = NotificationsRepository();

  /// Used by the badge on the Account tab and by the settings tile.
  final ValueNotifier<int> unreadCount = ValueNotifier<int>(0);

  final StreamController<AppNotification> _incoming =
      StreamController<AppNotification>.broadcast();

  /// Emits every notification that arrives while the app is open.
  Stream<AppNotification> get incoming => _incoming.stream;

  /// True while the notifications screen is open (no banner is shown then).
  bool screenOpen = false;

  List<AppNotification> _items = const [];
  bool _loading = false;
  Object? _error;
  String? _uid;
  RealtimeChannel? _channel;
  DateTime? _lastLoaded;

  List<AppNotification> get items => _items;
  bool get loading => _loading;
  bool get hasError => _error != null;

  /// Safe to call many times: it does nothing if it already runs for this user.
  Future<void> start() async {
    final uid = Supabase.instance.client.auth.currentUser?.id;
    if (uid == null) return;
    if (_uid == uid && _channel != null) return;
    await stop();
    _uid = uid;
    _subscribe(uid);
    await refresh();
  }

  /// Call on logout so the next account never sees this account's data.
  Future<void> stop() async {
    final channel = _channel;
    _channel = null;
    _uid = null;
    _items = const [];
    _error = null;
    _loading = false;
    _lastLoaded = null;
    unreadCount.value = 0;
    notifyListeners();
    if (channel != null) {
      try {
        await Supabase.instance.client.removeChannel(channel);
      } catch (_) {}
    }
  }

  Future<void> refresh() async {
    final uid = _uid;
    if (uid == null) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final list = await _repo.fetch(uid);
      if (_uid != uid) return; // the user changed while we were loading
      _items = list;
      _lastLoaded = DateTime.now();
      _recount();
    } catch (e) {
      debugPrint('Notifications load failed: $e');
      _error = e;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Used when the screen opens: skips the request if the data is fresh.
  Future<void> refreshIfStale() async {
    final last = _lastLoaded;
    if (last != null &&
        DateTime.now().difference(last) < const Duration(seconds: 30)) {
      return;
    }
    await refresh();
  }

  Future<void> markRead(String id) async {
    final index = _items.indexWhere((n) => n.id == id);
    if (index == -1 || _items[index].isRead) return;
    final updated = [..._items];
    updated[index] = updated[index].copyWith(isRead: true);
    _items = updated;
    _recount();
    notifyListeners();
    try {
      await _repo.markRead(id);
    } catch (_) {
      await refresh(); // go back to what the server says
    }
  }

  Future<void> delete(String id) async {
    final uid = _uid;
    await _repo.delete(id);
    if (_uid != uid) return;
    _items = _items.where((n) => n.id != id).toList();
    _recount();
    notifyListeners();
  }

  Future<void> markAllRead() async {
    final uid = _uid;
    if (uid == null || unreadCount.value == 0) return;
    _items = [for (final n in _items) n.isRead ? n : n.copyWith(isRead: true)];
    _recount();
    notifyListeners();
    try {
      await _repo.markAllRead(uid);
    } catch (_) {
      await refresh();
    }
  }

  void _subscribe(String uid) {
    _channel = Supabase.instance.client
        .channel('notifications:$uid')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'notifications',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: uid,
          ),
          callback: (payload) {
            final item = AppNotification.fromMap(
              Map<String, dynamic>.from(payload.newRecord),
            );
            _onIncoming(item);
          },
        )
        .subscribe();
  }

  void _onIncoming(AppNotification item) {
    if (_items.any((n) => n.id == item.id)) return;
    _items = [item, ..._items];
    _recount();
    notifyListeners();
    _incoming.add(item);
  }

  void _recount() {
    unreadCount.value = _items.where((n) => !n.isRead).length;
  }
}
