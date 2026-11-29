import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/model/client_request.dart';
import '../../data/repo/client_requests_repository.dart';

// the two tabs on the screen
enum RequestsTab { current, past }

class ClientRequestsProvider extends ChangeNotifier {
  final ClientRequestsRepository _repository;

  ClientRequestsProvider({ClientRequestsRepository? repository})
    : _repository = repository ?? ClientRequestsRepository();

  // state that the screen reads
  List<ClientRequest> _requests = [];
  bool isLoading = false;
  bool requiresLogin = false;
  Object? error;
  // id of the order being edited/cancelled right now, blocks double taps
  String? mutatingRequestId;
  RequestsTab tab = RequestsTab.current;
  // goes up on every load so an old slow response can't overwrite a newer one
  int _loadVersion = 0;
  // async calls can finish after dispose, this stops notifyListeners then
  bool _disposed = false;

  List<ClientRequest> get requests => List.unmodifiable(_requests);
  // current = pending / accepted / in_progress, past = the rest (see isCurrent)
  List<ClientRequest> get currentRequests =>
      _requests.where((r) => r.isCurrent).toList();
  List<ClientRequest> get pastRequests =>
      _requests.where((r) => !r.isCurrent && !r.isCancelled).toList();

  void setTab(RequestsTab value) {
    if (tab == value) return;
    tab = value;
    _notify();
  }

  Future<void> updatePendingRequest({
    required String orderId,
    required String address,
    required String description,
    required DateTime visitDate,
    required String timeSlot,
    required DateTime scheduledAt,
  }) async {
    // another edit or cancel is still running, ignore this one
    if (mutatingRequestId != null) return;
    mutatingRequestId = orderId;
    _notify();
    try {
      await _repository.updatePendingRequest(
        orderId: orderId,
        address: address,
        description: description,
        visitDate: visitDate,
        timeSlot: timeSlot,
        scheduledAt: scheduledAt,
      );
    } catch (exception) {
      debugPrint('client_requests: update failed: $exception');
      // let the screen show the error to the user
      rethrow;
    } finally {
      mutatingRequestId = null;
      _notify();
    }
  }

  Future<void> cancelPendingRequest(String orderId) async {
    if (mutatingRequestId != null) return;
    mutatingRequestId = orderId;
    _notify();
    try {
      await _repository.cancelPendingRequest(orderId);
    } catch (exception) {
      debugPrint('client_requests: cancel failed: $exception');
      rethrow;
    } finally {
      mutatingRequestId = null;
      _notify();
    }
  }

  Future<void> loadRequests() async {
    // remember which load this call is
    final loadVersion = ++_loadVersion;
    final userId = Supabase.instance.client.auth.currentUser?.id;
    // not logged in, the screen will show the login message
    if (userId == null) {
      requiresLogin = true;
      isLoading = false;
      error = null;
      _requests = [];
      _notify();
      return;
    }

    requiresLogin = false;
    isLoading = true;
    error = null;
    _notify();

    try {
      final loaded = await _repository.loadRequests(userId);
      // use the result only if no newer load started in the meantime
      if (loadVersion == _loadVersion) {
        _requests = loaded;
      }
    } catch (exception) {
      debugPrint('client_requests: load failed: $exception');
      if (loadVersion == _loadVersion) {
        error = exception;
        _requests = [];
      }
    } finally {
      if (loadVersion == _loadVersion) {
        isLoading = false;
        _notify();
      }
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
