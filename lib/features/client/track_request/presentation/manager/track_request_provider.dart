import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/model/tracked_request.dart';
import '../../data/repo/track_request_repository.dart';

// what happened when the client pressed the call button
enum CallResult { opened, noNumber, failed }

class TrackRequestProvider extends ChangeNotifier {
  final String orderId;
  final TrackRequestRepository _repository;

  TrackRequestProvider({
    required this.orderId,
    TrackRequestRepository? repository,
  }) : _repository = repository ?? TrackRequestRepository();

  // ---- state the screen reads ----
  TrackedRequest? request;
  bool isLoading = false;
  Object? error;
  bool mutating = false;

  Timer? _poll;
  int _loadVersion = 0;
  bool _disposed = false;

  bool get notFound => !isLoading && error == null && request == null;

  /// First load shows the loader. A silent load (polling / after an action)
  /// keeps the old data on screen and just swaps it when the new one arrives.
  Future<void> load({bool silent = false}) async {
    // old slow responses must not overwrite a newer one
    final version = ++_loadVersion;
    if (!silent) {
      isLoading = true;
      error = null;
      _notify();
    }
    try {
      final loaded = await _repository.fetch(orderId);
      if (version == _loadVersion) {
        request = loaded;
        error = null;
      }
    } catch (e) {
      debugPrint('track_request: load failed: $e');
      // a failed silent refresh shouldn't wipe a screen that already works
      if (version == _loadVersion && (!silent || request == null)) {
        error = e;
      }
    } finally {
      if (version == _loadVersion) {
        isLoading = false;
        _notify();
      }
    }
    _startPolling();
  }

  // Poll every 15 seconds so the client sees when the provider accepts.
  // It stops by itself once the order is finished or cancelled.
  void _startPolling() {
    if (_poll != null || _disposed) return;
    _poll = Timer.periodic(const Duration(seconds: 15), (timer) {
      final r = request;
      if (r != null && !r.request.isCurrent) {
        timer.cancel();
        _poll = null;
        return;
      }
      load(silent: true);
    });
  }

  /// Opens the phone dialer with the provider number already filled in.
  Future<CallResult> callProvider() async {
    final phone = request?.providerPhone;
    if (phone == null || phone.isEmpty) return CallResult.noNumber;
    try {
      final ok = await launchUrl(Uri(scheme: 'tel', path: phone));
      return ok ? CallResult.opened : CallResult.failed;
    } catch (e) {
      debugPrint('track_request: call failed: $e');
      return CallResult.failed;
    }
  }

  /// Changes the visit day and slot of a pending order.
  /// The db function also wants the address and description, so we send the current ones.
  Future<void> reschedule({
    required DateTime visitDate,
    required String timeSlot,
    required DateTime scheduledAt,
  }) async {
    final r = request;
    if (r == null || mutating) return;
    mutating = true;
    _notify();
    try {
      await _repository.updatePending(
        orderId: orderId,
        address: r.address ?? '',
        description: r.request.description ?? '',
        visitDate: visitDate,
        timeSlot: timeSlot,
        scheduledAt: scheduledAt,
      );
      await load(silent: true);
    } catch (e) {
      debugPrint('track_request: reschedule failed: $e');
      rethrow; // the screen shows the message
    } finally {
      mutating = false;
      _notify();
    }
  }

  Future<void> cancel() async {
    if (request == null || mutating) return;
    mutating = true;
    _notify();
    try {
      await _repository.cancelPending(orderId);
      await load(silent: true);
    } catch (e) {
      debugPrint('track_request: cancel failed: $e');
      rethrow;
    } finally {
      mutating = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _poll?.cancel();
    super.dispose();
  }
}
