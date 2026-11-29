import 'package:material_ui/material_ui.dart';

import 'package:sanad/features/notifications/data/model/app_notification.dart';
import 'package:sanad/features/notifications/notification_texts.dart';
import 'package:sanad/features/shared_settings/core/app_colors.dart';

/// One notification in the list.
///
/// Look rules (same tokens as the rest of the settings module):
///  - canvas = scaffold color, the card = Theme.cardColor (one neutral step up)
///  - separation comes from a 1px low-contrast border, no shadow
///  - the accent (teal) is used only for the unread dot, the unread tint and
///    the icon, so it stays a small part of the screen
///  - "unread" is shown by dot + bold title + tint, never by color alone
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.texts,
    required this.onTap,
    required this.onDelete,
  });

  final AppNotification notification;
  final NotificationTexts texts;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  IconData get _icon {
    switch (notification.type) {
      case 'order_placed':
        return Icons.assignment_outlined;
      case 'new_order':
        return Icons.notifications_active_outlined;
      case 'order_accepted':
        return Icons.check_circle_outline;
      case 'order_in_progress':
        return Icons.handyman_outlined;
      case 'order_completed':
        return Icons.task_alt;
      case 'order_cancelled_by_client':
      case 'order_cancelled_by_provider':
        return Icons.cancel_outlined;
      default:
        return Icons.notifications_none;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final unread = !notification.isRead;

    final title = texts.title(notification);
    final body = texts.body(notification);
    final time = texts.timeAgo(notification.createdAt);

    final border = scheme.onSurface.withValues(alpha: isDark ? 0.14 : 0.12);
    // 72% of onSurface keeps the contrast above 4.5:1 on both themes
    final secondary = scheme.onSurface.withValues(alpha: 0.72);
    final background = unread
        ? Color.alphaBlend(
            scheme.primary.withValues(alpha: isDark ? 0.14 : 0.06),
            theme.cardColor,
          )
        : theme.cardColor;
    final iconColor = notification.isCancellation
        ? AppColors.red
        : scheme.primary;

    return Semantics(
      container: true,
      label: '${unread ? '${texts.newLabel}. ' : ''}$title. $body. $time',
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: border, width: 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_icon, size: 22, color: iconColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                color: scheme.onSurface,
                                fontSize: 14,
                                fontWeight: unread
                                    ? FontWeight.w800
                                    : FontWeight.w600,
                              ),
                            ),
                          ),
                          if (unread) ...[
                            const SizedBox(width: 8),
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        body,
                        style: TextStyle(
                          color: secondary,
                          fontSize: 13,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        time,
                        style: TextStyle(color: secondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: texts.delete,
                  onPressed: onDelete,
                  icon: Icon(
                    Icons.delete_outline,
                    color: scheme.error,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
