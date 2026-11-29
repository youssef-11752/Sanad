import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/shared_settings/shared/widgets/profile_header_card.dart';

void main() {
  testWidgets('profile header grows to fit content without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 280,
              child: ProfileHeaderCard(
                name: 'يوسف محمد صاحب اسم طويل',
                phone: '01012345678',
                location: 'القاهرة، مدينة نصر، الحي السابع',
                accountLabel: 'حساب عميل',
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
