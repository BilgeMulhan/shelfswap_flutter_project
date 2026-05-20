import 'package:flutter_test/flutter_test.dart';

import 'package:shelfswap_flutter_project/models/request_item.dart';

void main() {
  group('RequestItem model tests', () {
    test('senderName returns email username before @ symbol', () {
      final request = RequestItem(
        id: 'request-1',
        senderId: 'sender-1',
        senderEmail: 'zeynep@sabanci.edu',
        receiverId: 'receiver-1',
        itemId: 'item-1',
        itemTitle: 'Desk Lamp',
        location: 'Dormitory',
        message: 'Is this still available?',
        status: 'pending',
        createdAt: DateTime.now(),
      );

      expect(request.senderName, 'zeynep');
    });

    test('senderName returns Unknown user when email is empty', () {
      final request = RequestItem(
        id: 'request-2',
        senderId: 'sender-2',
        senderEmail: '',
        receiverId: 'receiver-1',
        itemId: 'item-2',
        itemTitle: 'Notebook',
        location: 'Library',
        message: '',
        status: 'pending',
        createdAt: DateTime.now(),
      );

      expect(request.senderName, 'Unknown user');
    });

    test('time returns Just now for newly created request', () {
      final request = RequestItem(
        id: 'request-3',
        senderId: 'sender-3',
        senderEmail: 'test@sabanci.edu',
        receiverId: 'receiver-1',
        itemId: 'item-3',
        itemTitle: 'Headphones',
        location: 'Campus',
        message: '',
        status: 'pending',
        createdAt: DateTime.now(),
      );

      expect(request.time, 'Just now');
    });
  });
}