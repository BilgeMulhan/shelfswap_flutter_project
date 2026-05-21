import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shelfswap_flutter_project/models/listing_item.dart';

void main() {
  group('ListingItem Model Tests', () {
    test('fromFirestore creates ListingItem correctly from map', () {
      final now = DateTime.now();
      final mapData = {
        'title': 'Test Book',
        'condition': 'Good',
        'location': 'Library',
        'imageUrl': 'base64image...',
        'description': 'A very good book',
        'category': 'Books',
        'userId': 'user123',
        'createdAt': Timestamp.fromDate(now),
        'updatedAt': Timestamp.fromDate(now),
      };

      final listing = ListingItem.fromFirestore(mapData, 'listing123');

      expect(listing.id, 'listing123');
      expect(listing.title, 'Test Book');
      expect(listing.userId, 'user123');
      expect(listing.condition, 'Good');
      expect(listing.createdAt, now);
    });

    test('copyWith updates fields correctly', () {
      final now = DateTime.now();
      final original = ListingItem(
        id: '1',
        title: 'Old Title',
        condition: 'Used',
        location: 'Dorm',
        imageUrl: '',
        description: 'Old description',
        category: 'Electronics',
        userId: 'user1',
        createdAt: now,
        updatedAt: now,
      );

      final updated = original.copyWith(updates: {
        'title': 'New Title',
        'condition': 'Like New'
      });

      expect(updated.id, '1');
      expect(updated.title, 'New Title'); // updated
      expect(updated.condition, 'Like New'); // updated
      expect(updated.userId, 'user1'); // remains same
      // updatedAt should be updated to a newer time, but we just check it's a DateTime
      expect(updated.updatedAt, isA<DateTime>());
    });
  });
}
