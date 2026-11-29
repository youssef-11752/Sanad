import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:sanad/features/notifications/data/push_service.dart';
import 'package:sanad/features/session_security/data/device_login_request.dart';

enum SessionApprovalState {
  signedOut,
  checking,
  approved,
  waiting,
  denied,
  error,
}

class SessionSecurityController extends ChangeNotifier {
  SessionSecurityController._();

  static final SessionSecurityController instance =
      SessionSecurityController._();

  static const _deviceIdKey = 'session_security.device_id';
  SupabaseClient get _client => Supabase.instance.client;
  final List<DeviceLoginRequest> _incomingRequests = [];

  SessionApprovalState _state = SessionApprovalState.signedOut;
  String? _userId;
  String? _deviceId;
  String? _requestId;
  DateTime? _expiresAt;
  Object? _lastError;
  RealtimeChannel? _channel;
  StreamSubscription<AuthState>? _authSubscription;
  AppLifecycleListener? _lifecycleListener;
  Timer? _expiryTimer;
  Timer? _requestPollTimer;
  Timer? _incomingPollTimer;
  int _generation = 0;
  bool _started = false;
  bool _isSigningOut = false;

  SessionApprovalState get state => _state;
  Object? get lastError => _lastError;
  DateTime? get expiresAt => _expiresAt;
  String? get deviceId => _deviceId;
  List<DeviceLoginRequest> get incomingRequests =>
      List.unmodifiable(_incomingRequests);

  bool get isCurrentSessionApproved {
    final currentUserId = _client.auth.currentUser?.id;
    return currentUserId != null &&
        currentUserId == _userId &&
        _state == SessionApprovalState.approved;
  }

  bool get hasAuthenticatedSession => _client.auth.currentUser != null;

  bool get mustBlockCurrentSession =>
      _client.auth.currentUser != null && !isCurrentSessionApproved;

  @override
  void dispose() {
    unawaited(_authSubscription?.cancel());
    _lifecycleListener?.dispose();
    _cancelTimers();
    unawaited(_removeChannel());
    super.dispose();
  }

  Future<void> start() async {
    if (_started) return;
    _started = true;
    _lifecycleListener = AppLifecycleListener(onResume: _onResume);
    _authSubscription = _client.auth.onAuthStateChange.listen(_onAuthState);

    final currentUser = _client.auth.currentUser;
    if (currentUser != null) _beginAuthorization(currentUser.id);
  }

  void _onAuthState(AuthState authState) {
    if (authState.event == AuthChangeEvent.signedOut) {
      _clearSession();
      return;
    }

    if (authState.event != AuthChangeEvent.initialSession &&
        authState.event != AuthChangeEvent.signedIn) {
      return;
    }

    final userId = authState.session?.user.id;
    if (userId == null) return;
    _beginAuthorization(userId);
  }

  void _beginAuthorization(String userId, {bool retry = false}) {
    if (!retry &&
        _userId == userId &&
        _state != SessionApprovalState.signedOut) {
      return;
    }

    final generation = ++_generation;
    _userId = userId;
    _requestId = null;
    _expiresAt = null;
    _lastError = null;
    _state = SessionApprovalState.checking;
    _incomingRequests.clear();
    _cancelTimers();
    notifyListeners();
    unawaited(_authorizeDevice(userId, generation));
  }

  Future<void> _authorizeDevice(String userId, int generation) async {
    try {
      await _removeChannel();
      if (!_isCurrentGeneration(userId, generation)) return;

      final deviceId = await _getDeviceId();
      if (!_isCurrentGeneration(userId, generation)) return;
      _deviceId = deviceId;
      _subscribe(userId, deviceId);

      final response = await _client.rpc(
        'start_device_login',
        params: {
          'p_device_id': deviceId,
          'p_device_name': _deviceName,
        },
      );
      if (!_isCurrentGeneration(userId, generation)) return;

      if (response is! Map) {
        throw const FormatException('Unexpected login approval response');
      }
      final result = Map<String, dynamic>.from(response);
      switch (result['status']) {
        case 'approved':
          _setApproved(userId, generation);
          return;
        case 'pending':
          final requestId = result['request_id']?.toString();
          final expiresAt = DateTime.tryParse(
            (result['expires_at'] ?? '').toString(),
          );
          if (requestId == null || expiresAt == null) {
            throw const FormatException(
              'Pending login response is incomplete',
            );
          }
          _requestId = requestId;
          _expiresAt = expiresAt.toLocal();
          _state = SessionApprovalState.waiting;
          notifyListeners();
          _startPendingTimers(generation);
          await _refreshOwnRequest(generation);
          return;
        default:
          throw StateError('Unknown device login status');
      }
    } catch (error) {
      if (!_isCurrentGeneration(userId, generation)) return;
      debugPrint('Device login verification failed: $error');
      _lastError = error;
      _state = SessionApprovalState.error;
      notifyListeners();
    }
  }

  void _setApproved(String userId, int generation) {
    if (!_isCurrentGeneration(userId, generation)) return;
    _state = SessionApprovalState.approved;
    _requestId = null;
    _expiresAt = null;
    _lastError = null;
    _cancelPendingTimers();
    notifyListeners();
    unawaited(_refreshIncomingRequests(generation));
    _incomingPollTimer?.cancel();
    _incomingPollTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => unawaited(_refreshIncomingRequests(generation)),
    );
  }

  void _subscribe(String userId, String deviceId) {
    _channel = _client
        .channel('device-login:$userId:$deviceId')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'device_login_requests',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (payload) => _onRequestInserted(
            Map<String, dynamic>.from(payload.newRecord),
            deviceId,
            userId,
          ),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'device_login_requests',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (payload) => _onRequestUpdated(
            Map<String, dynamic>.from(payload.newRecord),
            userId,
            _generation,
          ),
        )
        .subscribe();
  }

  void _onRequestInserted(
    Map<String, dynamic> row,
    String deviceId,
    String userId,
  ) {
    if (!isCurrentSessionApproved ||
        _userId != userId ||
        row['requesting_device_id']?.toString() == deviceId ||
        row['status'] != 'pending') {
      return;
    }
    _addIncomingRequest(row);
  }

  void _onRequestUpdated(
    Map<String, dynamic> row,
    String userId,
    int generation,
  ) {
    if (!_isCurrentGeneration(userId, generation)) return;
    final requestId = row['id']?.toString();
    if (requestId == _requestId) {
      _applyOwnRequestStatus(row['status']?.toString(), generation);
      return;
    }
    if (row['status'] != 'pending') {
      _incomingRequests.removeWhere((request) => request.id == requestId);
      notifyListeners();
    }
  }

  void _addIncomingRequest(Map<String, dynamic> row) {
    try {
      final request = DeviceLoginRequest.fromMap(row);
      if (!request.expiresAt.isAfter(DateTime.now()) ||
          _incomingRequests.any((item) => item.id == request.id)) {
        return;
      }
      _incomingRequests.add(request);
      _incomingRequests.sort((a, b) => a.expiresAt.compareTo(b.expiresAt));
      notifyListeners();
    } catch (error) {
      debugPrint('Invalid device login request: $error');
    }
  }

  Future<void> _refreshIncomingRequests(int generation) async {
    final userId = _userId;
    final deviceId = _deviceId;
    if (userId == null ||
        deviceId == null ||
        !_isCurrentGeneration(userId, generation) ||
        !isCurrentSessionApproved) {
      return;
    }

    try {
      final rows = await _client
          .from('device_login_requests')
          .select(
            'id,user_id,requesting_device_id,requesting_device_name,expires_at,status',
          )
          .eq('user_id', userId)
          .eq('status', 'pending')
          .gt('expires_at', DateTime.now().toUtc().toIso8601String())
          .neq('requesting_device_id', deviceId)
          .order('created_at');
      if (!_isCurrentGeneration(userId, generation)) return;
      _incomingRequests
        ..clear()
        ..addAll(
          rows.map(
            (row) => DeviceLoginRequest.fromMap(
              Map<String, dynamic>.from(row),
            ),
          ),
        );
      notifyListeners();
    } catch (error) {
      debugPrint('Pending device logins could not be refreshed: $error');
    }
  }

  Future<void> respondToRequest(
    DeviceLoginRequest request, {
    required bool approve,
  }) async {
    final userId = _userId;
    final deviceId = _deviceId;
    if (userId == null ||
        deviceId == null ||
        !isCurrentSessionApproved ||
        request.userId != userId) {
      throw StateError('This device is not allowed to approve the request');
    }

    final response = await _client.rpc(
      'respond_to_device_login',
      params: {
        'p_request_id': request.id,
        'p_device_id': deviceId,
        'p_approved': approve,
      },
    );
    if (response != (approve ? 'approved' : 'rejected')) {
      throw StateError('The login request is no longer pending');
    }
    _incomingRequests.removeWhere((item) => item.id == request.id);
    notifyListeners();
  }

  void discardExpiredRequest(String requestId) {
    final index = _incomingRequests.indexWhere(
      (request) => request.id == requestId,
    );
    if (index == -1 ||
        _incomingRequests[index].expiresAt.isAfter(DateTime.now())) {
      return;
    }
    _incomingRequests.removeAt(index);
    notifyListeners();
  }

  Future<void> _refreshOwnRequest(int generation) async {
    final userId = _userId;
    final requestId = _requestId;
    if (userId == null ||
        requestId == null ||
        !_isCurrentGeneration(userId, generation)) {
      return;
    }

    try {
      final row = await _client
          .from('device_login_requests')
          .select('status,expires_at')
          .eq('id', requestId)
          .eq('user_id', userId)
          .maybeSingle();
      if (!_isCurrentGeneration(userId, generation) || row == null) return;
      final expiresAt = DateTime.tryParse(
        (row['expires_at'] ?? '').toString(),
      );
      if (expiresAt != null) _expiresAt = expiresAt.toLocal();
      _applyOwnRequestStatus(row['status']?.toString(), generation);
    } catch (error) {
      debugPrint('Device login status check failed: $error');
    }
  }

  void _applyOwnRequestStatus(String? status, int generation) {
    final userId = _userId;
    if (userId == null || !_isCurrentGeneration(userId, generation)) return;
    if (status == 'approved') {
      _setApproved(userId, generation);
    } else if (status == 'rejected' || status == 'expired') {
      _state = SessionApprovalState.denied;
      notifyListeners();
      unawaited(_signOutCurrentSession());
    }
  }

  void _startPendingTimers(int generation) {
    _cancelPendingTimers();
    final expiresAt = _expiresAt;
    if (expiresAt == null) {
      unawaited(_signOutCurrentSession());
      return;
    }
    final remaining = expiresAt.difference(DateTime.now());
    if (remaining <= Duration.zero) {
      unawaited(_signOutCurrentSession());
      return;
    }
    _expiryTimer = Timer(remaining, () => _expireCurrentRequest(generation));
    _requestPollTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => unawaited(_refreshOwnRequest(generation)),
    );
  }

  void _expireCurrentRequest(int generation) {
    final userId = _userId;
    if (userId == null ||
        !_isCurrentGeneration(userId, generation) ||
        _state != SessionApprovalState.waiting) {
      return;
    }
    _state = SessionApprovalState.denied;
    notifyListeners();
    unawaited(_signOutCurrentSession());
  }

  Future<void> _signOutCurrentSession() async {
    if (_isSigningOut) return;
    _isSigningOut = true;
    try {
      await PushService.instance.beforeSignOut();
      await _client.auth.signOut();
    } catch (error) {
      debugPrint('Signing out the unapproved device failed: $error');
      _lastError = error;
      _state = SessionApprovalState.error;
      notifyListeners();
    } finally {
      _isSigningOut = false;
    }
  }

  Future<void> retry() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    _beginAuthorization(userId, retry: true);
  }

  Future<void> signOutUnapprovedSession() => _signOutCurrentSession();

  Future<void> _onResume() async {
    final generation = _generation;
    if (_state == SessionApprovalState.waiting) {
      await _refreshOwnRequest(generation);
    } else if (_state == SessionApprovalState.approved) {
      await _refreshIncomingRequests(generation);
    }
  }

  void _clearSession() {
    ++_generation;
    _userId = null;
    _deviceId = null;
    _requestId = null;
    _expiresAt = null;
    _lastError = null;
    _state = SessionApprovalState.signedOut;
    _incomingRequests.clear();
    _cancelTimers();
    unawaited(_removeChannel());
    notifyListeners();
  }

  bool _isCurrentGeneration(String userId, int generation) =>
      _generation == generation && _userId == userId;

  Future<void> _removeChannel() async {
    final channel = _channel;
    _channel = null;
    if (channel == null) return;
    try {
      await _client.removeChannel(channel);
    } catch (error) {
      debugPrint('Device login realtime channel cleanup failed: $error');
    }
  }

  void _cancelPendingTimers() {
    _expiryTimer?.cancel();
    _requestPollTimer?.cancel();
    _expiryTimer = null;
    _requestPollTimer = null;
  }

  void _cancelTimers() {
    _cancelPendingTimers();
    _incomingPollTimer?.cancel();
    _incomingPollTimer = null;
  }

  Future<String> _getDeviceId() async {
    final preferences = await SharedPreferences.getInstance();
    final existing = preferences.getString(_deviceIdKey);
    if (existing != null && _isUuid(existing)) return existing;

    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
    final deviceId =
        '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
        '${hex.substring(20)}';
    await preferences.setString(_deviceIdKey, deviceId);
    return deviceId;
  }

  bool _isUuid(String value) => RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
  ).hasMatch(value);

  String get _deviceName {
    if (kIsWeb) return 'Web browser';
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'Android device',
      TargetPlatform.iOS => 'iPhone or iPad',
      TargetPlatform.macOS => 'Mac',
      TargetPlatform.windows => 'Windows device',
      TargetPlatform.linux => 'Linux device',
      TargetPlatform.fuchsia => 'Flutter device',
    };
  }
}
