import 'package:chat_app/features/auth/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('User.fromMap', () {
    test('parses lastSeen as an ISO date string', () {
      final expected = DateTime.utc(2025, 1, 2, 3, 4, 5);

      final user = User.fromMap({
        'id': 'user-id',
        'fullname': 'Test User',
        'email': 'test@example.com',
        'lastSeen': expected.toIso8601String(),
      });

      expect(user.lastSeen, expected);
    });

    test('parses lastSeen as milliseconds since epoch', () {
      final expected = DateTime.fromMillisecondsSinceEpoch(1735787045000);

      final user = User.fromMap({
        'id': 'user-id',
        'fullname': 'Test User',
        'email': 'test@example.com',
        'lastSeen': 1735787045000,
      });

      expect(user.lastSeen, expected);
    });

    test('parses lastSeen as a Firestore timestamp', () {
      final expected = DateTime.utc(2025, 1, 2, 3, 4, 5);

      final user = User.fromMap({
        'id': 'user-id',
        'fullname': 'Test User',
        'email': 'test@example.com',
        'lastSeen': Timestamp.fromDate(expected),
      });

      expect(user.lastSeen.isAtSameMomentAs(expected), isTrue);
    });
  });
}
