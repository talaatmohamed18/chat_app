import 'package:chat_app/features/chat/data/models/chat_message.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'serializes and restores the timestamp field used by Firestore queries',
    () {
      final timestamp = DateTime.fromMillisecondsSinceEpoch(123456789);
      final message = ChatMessage(
        id: 'message-1',
        senderId: 'sender',
        recieverId: 'receiver',
        content: 'Hello',
        timeStamp: timestamp,
      );

      final serialized = message.toMap();
      final restored = ChatMessage.fromMap(serialized);

      expect(serialized, contains('timeStamp'));
      expect(serialized, isNot(contains('timestamp')));
      expect(restored.timeStamp, timestamp);
      expect(restored.content, 'Hello');
    },
  );
}
