import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/features/notifications/data/model/app_notification.dart';
import 'package:sanad/features/notifications/notification_texts.dart';
import 'package:sanad/features/notifications/presentation/widgets/notification_card.dart';

void main() {
  testWidgets('delete button deletes without opening the notification', (
    tester,
  ) async {
    var opened = false;
    var deleted = false;
    final notification = AppNotification(
      id: 'notification-id',
      type: 'order_placed',
      orderId: 'order-id',
      data: const {},
      isRead: false,
      createdAt: DateTime(2026, 11, 29),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        home: Builder(
          builder: (context) => Scaffold(
            body: NotificationCard(
              notification: notification,
              texts: NotificationTexts.of(context),
              onTap: () => opened = true,
              onDelete: () => deleted = true,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pump();

    expect(deleted, isTrue);
    expect(opened, isFalse);
  });
}
