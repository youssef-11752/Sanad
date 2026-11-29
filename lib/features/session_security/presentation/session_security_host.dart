import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:sanad/core/routes/root_navigator_key.dart';
import 'package:sanad/features/session_security/data/device_login_request.dart';
import 'package:sanad/features/session_security/data/session_security_controller.dart';
import 'package:sanad/features/session_security/presentation/session_security_texts.dart';

class SessionSecurityHost extends StatefulWidget {
  const SessionSecurityHost({super.key, required this.child});

  final Widget child;

  @override
  State<SessionSecurityHost> createState() => _SessionSecurityHostState();
}

class _SessionSecurityHostState extends State<SessionSecurityHost> {
  final SessionSecurityController _controller =
      SessionSecurityController.instance;
  bool _dialogScheduled = false;
  bool _dialogShowing = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_scheduleDialog);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scheduleDialog());
  }

  @override
  void dispose() {
    _controller.removeListener(_scheduleDialog);
    super.dispose();
  }

  void _scheduleDialog() {
    if (_dialogShowing ||
        _dialogScheduled ||
        _controller.incomingRequests.isEmpty) {
      return;
    }

    _dialogScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dialogScheduled = false;
      if (!mounted || _dialogShowing) return;
      final requests = _controller.incomingRequests;
      final request = requests.isEmpty ? null : requests.first;
      if (request != null) _showDialog(request);
    });
  }

  Future<void> _showDialog(DeviceLoginRequest request) async {
    final navigatorContext = rootNavigatorKey.currentState?.overlay?.context;
    if (navigatorContext == null) return;

    _dialogShowing = true;
    try {
      await showDialog<void>(
        context: navigatorContext,
        barrierDismissible: false,
        builder: (_) => _DeviceLoginApprovalDialog(
          request: request,
          controller: _controller,
        ),
      );
    } finally {
      _dialogShowing = false;
      if (mounted) _scheduleDialog();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _DeviceLoginApprovalDialog extends StatefulWidget {
  const _DeviceLoginApprovalDialog({
    required this.request,
    required this.controller,
  });

  final DeviceLoginRequest request;
  final SessionSecurityController controller;

  @override
  State<_DeviceLoginApprovalDialog> createState() =>
      _DeviceLoginApprovalDialogState();
}

class _DeviceLoginApprovalDialogState
    extends State<_DeviceLoginApprovalDialog> {
  late int _secondsRemaining;
  Timer? _timer;
  bool _submitting = false;
  bool _expired = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = _remainingSeconds;
    widget.controller.addListener(_onControllerChanged);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final seconds = _remainingSeconds;
      if (seconds <= 0) {
        setState(() {
          _secondsRemaining = 0;
          _expired = true;
        });
        _timer?.cancel();
        widget.controller.discardExpiredRequest(widget.request.id);
        return;
      }
      setState(() => _secondsRemaining = seconds);
    });
  }

  void _onControllerChanged() {
    if (!mounted ||
        widget.controller.incomingRequests.any(
          (request) => request.id == widget.request.id,
        )) {
      return;
    }
    Navigator.of(context).pop();
  }

  int get _remainingSeconds {
    final remaining = widget.request.expiresAt.difference(DateTime.now());
    return remaining.isNegative ? 0 : remaining.inSeconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    widget.controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  Future<void> _respond(bool approve) async {
    if (_submitting || _expired) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await widget.controller.respondToRequest(
        widget.request,
        approve: approve,
      );
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = SessionSecurityTexts.of(context).responseFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = SessionSecurityTexts.of(context);
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(texts.requestTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(texts.requestBody(widget.request.deviceName)),
          const SizedBox(height: 12),
          Text(
            _expired
                ? texts.expired
                : texts.secondsRemaining(_secondsRemaining),
            style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _submitting || _expired ? null : () => _respond(false),
          child: Text(texts.deny),
        ),
        FilledButton(
          onPressed: _submitting || _expired ? null : () => _respond(true),
          child: _submitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(texts.approve),
        ),
      ],
    );
  }
}
