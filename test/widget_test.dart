import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shelfswap_flutter_project/models/request_item.dart';
import 'package:shelfswap_flutter_project/widgets/request_card.dart';

void main() {
  testWidgets('RequestCard displays request information and action buttons',
      (WidgetTester tester) async {
    final request = RequestItem(
      id: 'request-1',
      senderId: 'sender-1',
      senderEmail: 'ayse@sabanci.edu',
      receiverId: 'receiver-1',
      itemId: 'item-1',
      itemTitle: 'Calculus Book',
      location: 'Sabanci University',
      message: 'Can I borrow this book?',
      status: 'pending',
      createdAt: DateTime.now(),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RequestCard(
            request: request,
            showActions: true,
            onAccept: () {},
            onDecline: () {},
          ),
        ),
      ),
    );

    expect(find.text('Calculus Book'), findsOneWidget);
    expect(find.text('From: ayse'), findsOneWidget);
    expect(find.text('ayse@sabanci.edu'), findsOneWidget);
    expect(find.text('Sabanci University'), findsOneWidget);
    expect(find.text('Can I borrow this book?'), findsOneWidget);
    expect(find.text('pending'), findsOneWidget);
    expect(find.text('Accept'), findsOneWidget);
    expect(find.text('Decline'), findsOneWidget);
  });
}