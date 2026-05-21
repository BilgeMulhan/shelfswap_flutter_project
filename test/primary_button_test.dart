import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shelfswap_flutter_project/widgets/primary_button.dart';

void main() {
  testWidgets('PrimaryButton renders correctly and triggers onPressed',
      (WidgetTester tester) async {
    bool wasPressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            text: 'Submit Request',
            onPressed: () {
              wasPressed = true;
            },
          ),
        ),
      ),
    );

    // Verify the text is displayed
    expect(find.text('Submit Request'), findsOneWidget);

    // Tap the button
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    // Verify the callback was triggered
    expect(wasPressed, isTrue);
  });
}
