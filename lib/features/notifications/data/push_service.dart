import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/features/notifications/data/model/app_notification.dart';
import 'package:sanad/features/notifications/data/repo/notifications_repository.dart';
import 'package:sanad/features/notifications/notification_texts.dart';
import 'package:sanad/features/notifications/presentation/manager/notifications_controller.dart';
import 'package:sanad/features/shared_settings/core/app_preferences.dart'
    show AppLocaleController;

/// Give this key to MaterialApp.router(scaffoldMessengerKey: ...) so the
/// in-app banner can be shown from anywhere.
final GlobalKey<ScaffoldMessengerState> rootMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

enum PushToggleResult { ok, permissionDenied, unavailable }

/// Phone notifications (Firebase Cloud Messaging) while the app is closed or
/// in the background, plus the small banner while the app is open.
///
/// How a phone notification travels:
///   order changes -> db trigger creates a `notifications` row
///   -> db trigger calls the Edge Function `send-push`
///   -> the function reads this phone's token from `device_tokens`
///   -> Firebase delivers it to the phone.
/// This class only (1) saves the phone token for the signed-in user and
/// (2) opens the notifications screen when a notification is tapped.
class PushService {
  PushService._();

  static final PushService instance = PushService._();

  static const _prefKey = 'push_enabled';

  final NotificationsRepository _repo = NotificationsRepository();

  /// The phone-notifications switch in the notifications screen.
  final ValueNotifier<bool> enabled = ValueNotifier<bool>(true);

  bool _initialised = false;
  bool _firebaseReady = false;
  bool _pendingOpen = false;
  String? _registeredToken;
  VoidCallback? _onOpen;
  // keep a reference so the listener is not garbage collected
  // ignore: unused_field
  AppLifecycleListener? _lifecycle;

  /// Call once from main(). Never throws: if Firebase is not set up yet the
  /// app still works, only the phone notifications are off.
  Future<void> init({required VoidCallback onOpenNotifications}) async {
    if (_initialised) return;
    _initialised = true;
    _onOpen = onOpenNotifications;

    try {
      final prefs = await SharedPreferences.getInstance();
      enabled.value = prefs.getBool(_prefKey) ?? true;
    } catch (_) {}

    // in-app banner while the app is open
    NotificationsController.instance.incoming.listen(_showBanner);
    // events can be missed while the app sleeps: reload when it comes back
    _lifecycle = AppLifecycleListener(
      onResume: () => NotificationsController.instance.refresh(),
    );
    // the language changed in Settings: tell the server so the next phone
    // notification comes in the new language
    AppLocaleController.current.addListener(_syncToken);

    try {
      await Firebase.initializeApp();
      _firebaseReady = true;
      final messaging = FirebaseMessaging.instance;
      messaging.onTokenRefresh.listen(_register);
      // app was in the background and the user tapped the notification
      FirebaseMessaging.onMessageOpenedApp.listen((_) => _onOpen?.call());
      // app was closed and the notification started it: the shell opens the
      // screen when it is ready (see openIfPending)
      final initial = await messaging.getInitialMessage();
      if (initial != null) _pendingOpen = true;
    } catch (e) {
      debugPrint('Push notifications are off (Firebase not ready): $e');
    }
  }

  /// Shells call this after they are on screen.
  void openIfPending() {
    if (!_pendingOpen) return;
    _pendingOpen = false;
    _onOpen?.call();
  }

  /// Asks for permission and saves this phone's token for the signed-in user.
  /// Called by both main shells every time they open.
  Future<void> registerForCurrentUser() async {
    if (!_firebaseReady || !enabled.value) return;
    if (Supabase.instance.client.auth.currentUser == null) return;
    try {
      final settings = await FirebaseMessaging.instance.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) return;
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) await _register(token);
    } catch (e) {
      debugPrint('Push registration failed: $e');
    }
  }

  /// The switch in the notifications screen.
  Future<PushToggleResult> setEnabled(bool value) async {
    if (value) {
      if (!_firebaseReady) return PushToggleResult.unavailable;
      try {
        final settings = await FirebaseMessaging.instance.requestPermission();
        if (settings.authorizationStatus == AuthorizationStatus.denied) {
          return PushToggleResult.permissionDenied;
        }
      } catch (_) {
        return PushToggleResult.unavailable;
      }
      await _saveEnabled(true);
      await registerForCurrentUser();
    } else {
      await _saveEnabled(false);
      await _unregister();
    }
    return PushToggleResult.ok;
  }

  /// Call BEFORE auth.signOut(): removes this phone from the account's list
  /// (so the next user of the phone does not get the old user's notifications)
  /// and stops the realtime listener.
  Future<void> beforeSignOut() async {
    await NotificationsController.instance.stop();
    await _unregister();
  }

  // ------------------------------------------------------------------ private
  Future<void> _saveEnabled(bool value) async {
    enabled.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefKey, value);
    } catch (_) {}
  }

  Future<void> _register(String token) async {
    if (!enabled.value) return;
    if (Supabase.instance.client.auth.currentUser == null) return;
    try {
      await _repo.registerDeviceToken(
        token: token,
        platform: defaultTargetPlatform == TargetPlatform.iOS
            ? 'ios'
            : 'android',
        locale: AppLocaleController.current.value.languageCode,
      );
      _registeredToken = token;
    } catch (e) {
      debugPrint('Saving the push token failed: $e');
    }
  }

  Future<void> _unregister() async {
    if (Supabase.instance.client.auth.currentUser == null) return;
    try {
      final token =
          _registeredToken ??
          (_firebaseReady ? await FirebaseMessaging.instance.getToken() : null);
      if (token != null) await _repo.unregisterDeviceToken(token);
      _registeredToken = null;
    } catch (e) {
      debugPrint('Removing the push token failed: $e');
    }
  }

  void _syncToken() {
    final token = _registeredToken;
    if (token != null) _register(token);
  }

  void _showBanner(AppNotification n) {
    // the list is already on screen, no need for a banner
    if (NotificationsController.instance.screenOpen) return;
    final messenger = rootMessengerKey.currentState;
    if (messenger == null) return;
    final texts = NotificationTexts.current();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: DarkTeal,
          duration: const Duration(seconds: 5),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                texts.title(n),
                style: const TextStyle(
                  color: SeaShell,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                texts.body(n),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: SeaShell, fontSize: 13),
              ),
            ],
          ),
          action: SnackBarAction(
            label: texts.view,
            textColor: Champagane,
            onPressed: () => _onOpen?.call(),
          ),
        ),
      );
  }
}
