import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shelfswap_flutter_project/widgets/custom_bottom_nav_bar.dart';

void main() {
  testWidgets('CustomBottomNavBar renders all items and handles taps',
      (WidgetTester tester) async {
    int tappedIndex = -1;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: CustomBottomNavBar(
            currentIndex: 0,
            onTap: (index) {
              tappedIndex = index;
            },
          ),
        ),
      ),
    );

    // Verify all tabs are rendered
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Requests'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // Tap on the 'Profile' tab (index 3)
    await tester.tap(find.text('Profile'));
    await tester.pump();

    // Verify callback was triggered with correct index
    expect(tappedIndex, 3);
  });
}
