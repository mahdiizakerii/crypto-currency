import 'package:crypto_currency/config/services/biometric_service.dart';
import 'package:crypto_currency/feature/login/pressentation/widgets/bottom_sheet_biometric.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('fingerprint sheet uses a white surface and dark action text', (
    WidgetTester tester,
  ) async {
    late Future<bool> confirmation;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () {
                confirmation = FingerprintBottomSheet.show(
                  context,
                  biometricService: BiometricService(),
                );
              },
              child: const Text('Open fingerprint sheet'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open fingerprint sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Verify'), findsOneWidget);
    final cancel = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Cancel'),
    );
    final verify = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Verify'),
    );
    expect(cancel.style?.foregroundColor?.resolve({}), Colors.grey.shade900);
    expect(verify.style?.foregroundColor?.resolve({}), Colors.grey.shade900);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == Colors.white,
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await confirmation, isFalse);
  });
}
