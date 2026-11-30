import '../../../auth/data/models/user_model.dart';
import '../models/chat_message.dart';
import '../models/chat_room.dart';

abstract class ChatRepository {
  Future<ChatRoom> createChat({
    required User targetUser,
    required User currentUser,
  });

  // Home
  Stream<List<ChatRoom>> getChatRooms(String userId);
  Future<List<ChatRoom>> getPaginatedChatRooms(
    String userId, {
    int limit = 10,
    String? lastRoomId,
  });

  // Chat Messages
  Future<void> sendMessage(String roomId, ChatMessage message);
  Stream<List<ChatMessage>> listenToChatMessages(String roomId);
  Future<List<ChatMessage>> getPaginatedChatMessages(
    String roomId, {
    int limit = 10,
    String? lastMessageId,
  });
  // Message Status
  Future<void> markMessageAsRead(String roomId, String messageId);
  // User Status
  Future<void> updateUserOnlineStatus(String userId, bool isOnline);
  Future<void> updateUserLastSeen(String userId);
  Stream<bool> getUserOnlineStatus(String userId);
}
