import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shelfswap_flutter_project/widgets/custom_text_field.dart';

void main() {
  testWidgets('CustomTextField renders correctly and accepts input',
      (WidgetTester tester) async {
    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomTextField(
            controller: controller,
            hintText: 'Enter email',
            icon: Icons.email,
          ),
        ),
      ),
    );

    // Verify initial render
    expect(find.byType(CustomTextField), findsOneWidget);
    expect(find.byIcon(Icons.email), findsOneWidget);
    expect(find.text('Enter email'), findsOneWidget);

    // Enter text and verify
    await tester.enterText(find.byType(TextField), 'test@sabanci.edu');
    expect(controller.text, 'test@sabanci.edu');
  });

  testWidgets('CustomTextField respects obscureText property',
      (WidgetTester tester) async {
    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomTextField(
            controller: controller,
            hintText: 'Password',
            icon: Icons.lock,
            obscureText: true,
          ),
        ),
      ),
    );

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.obscureText, isTrue);
  });
}
