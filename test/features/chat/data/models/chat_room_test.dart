import 'package:chat_app/features/auth/data/models/user_model.dart';
import 'package:chat_app/features/chat/data/models/chat_room.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatRoom serialization', () {
    test('serializes and restores participants as user maps', () {
      final currentUser = User(
        id: 'current',
        fullname: 'Current User',
        email: 'current@example.com',
      );
      final targetUser = User(
        id: 'target',
        fullname: 'Target User',
        email: 'target@example.com',
      );
      final room = ChatRoom(
        id: 'current_target',
        participantIds: [currentUser.id, targetUser.id],
        participants: {currentUser.id: currentUser, targetUser.id: targetUser},
        createdAt: DateTime.fromMillisecondsSinceEpoch(1),
        updatedAt: DateTime.fromMillisecondsSinceEpoch(2),
      );

      final serialized = room.toMap();
      final restored = ChatRoom.fromMap(serialized);

      expect(
        serialized['participants']['current'],
        isA<Map<String, dynamic>>(),
      );
      expect(restored.participants[currentUser.id]?.id, currentUser.id);
      expect(restored.participants[targetUser.id]?.id, targetUser.id);
    });
  });
}
