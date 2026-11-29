/// One row of the `notifications` table.
///
/// The database stores only `type` + `data`; the text shown to the user is
/// built in the app (NotificationTexts) so it follows the language chosen in
/// Settings.
class AppNotification {
  final String id;
  final String type;
  final String? orderId;
  final Map<String, dynamic> data;
  final bool isRead;
  final DateTime createdAt;

  const AppNotification({
    required this.id,
    required this.type,
    required this.orderId,
    required this.data,
    required this.isRead,
    required this.createdAt,
  });

  /// Types that are sent to the provider. Everything else goes to the client.
  bool get isForProvider =>
      type == 'new_order' || type == 'order_cancelled_by_client';

  bool get isCancellation =>
      type == 'order_cancelled_by_client' ||
      type == 'order_cancelled_by_provider';

  AppNotification copyWith({bool? isRead}) => AppNotification(
    id: id,
    type: type,
    orderId: orderId,
    data: data,
    isRead: isRead ?? this.isRead,
    createdAt: createdAt,
  );

  factory AppNotification.fromMap(Map<String, dynamic> map) {
    final raw = map['data'];
    return AppNotification(
      id: map['id'].toString(),
      type: (map['type'] ?? '').toString(),
      orderId: map['order_id']?.toString(),
      data: raw is Map ? Map<String, dynamic>.from(raw) : const {},
      isRead: map['is_read'] == true,
      createdAt:
          DateTime.tryParse((map['created_at'] ?? '').toString())?.toLocal() ??
          DateTime.now(),
    );
  }
}
