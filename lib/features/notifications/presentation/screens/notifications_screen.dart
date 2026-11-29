import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:sanad/features/client/track_request/presentation/screens/track_request_screen.dart';
import 'package:sanad/features/notifications/data/model/app_notification.dart';
import 'package:sanad/features/notifications/data/push_service.dart';
import 'package:sanad/features/notifications/notification_texts.dart';
import 'package:sanad/features/notifications/presentation/manager/notifications_controller.dart';
import 'package:sanad/features/notifications/presentation/widgets/notification_card.dart';

/// Notifications screen, shared by the client and the provider.
/// It must live inside SettingsScope (theme + language of the settings
/// module): the Account tab opens it through the settings navigator, and the
/// `/notifications` route wraps it (see notifications_route.dart).
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificationsController _controller = NotificationsController.instance;

  @override
  void initState() {
    super.initState();
    _controller.screenOpen = true;
    // start() does nothing if the shell already started it
    unawaited(_controller.start().then((_) => _controller.refreshIfStale()));
  }

  @override
  void dispose() {
    _controller.screenOpen = false;
    super.dispose();
  }

  void _close() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }
    // opened from the `/notifications` route (a phone notification was tapped)
    final router = GoRouter.of(context);
    if (router.canPop()) {
      router.pop();
    } else {
      router.go('/splash'); // splash sends each role to its own home
    }
  }

  Future<void> _open(AppNotification n) async {
    unawaited(_controller.markRead(n.id));
    final orderId = n.orderId;
    // The provider has no order screen yet, so for him the tap only marks the
    // notification as read. The client goes to the order tracking screen.
    if (n.isForProvider || orderId == null) return;
    // root navigator: the tracking screen uses the app theme, not the
    // settings theme
    await Navigator.of(
      context,
      rootNavigator: true,
    ).push(TrackRequestScreen.route(orderId));
  }

  Future<void> _delete(AppNotification n, NotificationTexts texts) async {
    try {
      await _controller.delete(n.id);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.deleteFailed)));
    }
  }

  Future<void> _togglePush(bool value) async {
    final result = await PushService.instance.setEnabled(value);
    if (!mounted || result == PushToggleResult.ok) return;
    final texts = NotificationTexts.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result == PushToggleResult.permissionDenied
              ? texts.pushDenied
              : texts.pushUnavailable,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final texts = NotificationTexts.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            return Column(
              children: [
                _Header(
                  texts: texts,
                  onBack: _close,
                  onMarkAll: () => unawaited(_controller.markAllRead()),
                ),
                Expanded(child: _buildBody(context, texts)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, NotificationTexts texts) {
    final items = _controller.items;

    if (_controller.loading && items.isEmpty) {
      return Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.primary,
        ),
      );
    }

    final children = <Widget>[
      _PushSwitchCard(texts: texts, onChanged: _togglePush),
    ];

    if (items.isEmpty) {
      children.add(
        _controller.hasError
            ? _MessageState(
                icon: Icons.cloud_off_outlined,
                title: texts.errorTitle,
                subtitle: texts.errorSubtitle,
                actionLabel: texts.retry,
                onAction: () => unawaited(_controller.refresh()),
              )
            : _MessageState(
                icon: Icons.notifications_none,
                title: texts.emptyTitle,
                subtitle: texts.emptySubtitle,
              ),
      );
    } else {
      for (final n in items) {
        children
          ..add(const SizedBox(height: 10))
          ..add(
            NotificationCard(
              notification: n,
              texts: texts,
              onTap: () => unawaited(_open(n)),
              onDelete: () => unawaited(_delete(n, texts)),
            ),
          );
      }
    }

    return RefreshIndicator(
      color: Theme.of(context).colorScheme.primary,
      onRefresh: _controller.refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: children,
      ),
    );
  }
}

/// Back button, title and "mark all as read". Both buttons are square icon
/// buttons of 48x48 with a tooltip (which is also their screen reader name).
class _Header extends StatelessWidget {
  const _Header({
    required this.texts,
    required this.onBack,
    required this.onMarkAll,
  });

  final NotificationTexts texts;
  final VoidCallback onBack;
  final VoidCallback onMarkAll;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    const box = BoxConstraints.tightFor(width: 48, height: 48);

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Row(
        children: [
          IconButton(
            tooltip: texts.back,
            onPressed: onBack,
            constraints: box,
            padding: EdgeInsets.zero,
            icon: Icon(
              isRtl ? Icons.arrow_forward : Icons.arrow_back,
              color: scheme.primary,
              size: 22,
            ),
          ),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                texts.screenTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: scheme.primary,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: texts.markAllRead,
            onPressed: onMarkAll,
            constraints: box,
            padding: EdgeInsets.zero,
            icon: Icon(Icons.done_all, size: 22, color: scheme.primary),
          ),
        ],
      ),
    );
  }
}

/// The "phone notifications" switch. A labelled switch (not an icon button)
/// because it is a setting and needs words.
class _PushSwitchCard extends StatelessWidget {
  const _PushSwitchCard({required this.texts, required this.onChanged});

  final NotificationTexts texts;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: theme.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          color: scheme.onSurface.withValues(alpha: isDark ? 0.14 : 0.12),
        ),
      ),
      child: ValueListenableBuilder<bool>(
        valueListenable: PushService.instance.enabled,
        builder: (context, on, _) => SwitchListTile(
          value: on,
          onChanged: onChanged,
          activeColor: scheme.primary,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          secondary: Icon(Icons.phone_android, color: scheme.primary),
          title: Text(
            texts.pushTitle,
            style: TextStyle(
              color: scheme.onSurface,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            texts.pushSubtitle,
            style: TextStyle(
              color: scheme.onSurface.withValues(alpha: 0.72),
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}

/// Empty state and error state (same layout: icon, title, hint, optional button).
class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 56),
      child: Column(
        children: [
          Icon(icon, size: 48, color: scheme.primary.withValues(alpha: 0.85)),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: scheme.onSurface,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: scheme.onSurface.withValues(alpha: 0.72),
              fontSize: 13,
              height: 1.45,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: onAction,
              style: ElevatedButton.styleFrom(
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                minimumSize: const Size(160, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              child: Text(
                actionLabel!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
