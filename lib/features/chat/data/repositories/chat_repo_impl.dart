import '../../../auth/data/models/user_model.dart';
import '../datasource/chat_remote_datasource.dart';
import '../models/chat_message.dart';
import '../models/chat_room.dart';
import 'chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDatasource _chatRemoteDatasource;

  ChatRepositoryImpl({required ChatRemoteDatasource chatRemoteDatasource})
    : _chatRemoteDatasource = chatRemoteDatasource;

  @override
  Future<ChatRoom> createChat({
    required User targetUser,
    required User currentUser,
  }) {
    return _chatRemoteDatasource.createChat(
      targetUser: targetUser,
      currentUser: currentUser,
    );
  }

  @override
  Future<List<ChatMessage>> getPaginatedChatMessages(
    String roomId, {
    int limit = 10,
    String? lastMessageId,
  }) {
    return _chatRemoteDatasource.getPaginatedChatMessages(
      roomId,
      lastMessageId: lastMessageId,
      limit: limit,
    );
  }

  @override
  Stream<List<ChatRoom>> getChatRooms(String userId) {
    return _chatRemoteDatasource.getChatRooms(userId);
  }

  @override
  Future<List<ChatRoom>> getPaginatedChatRooms(
    String userId, {
    int limit = 10,
    String? lastRoomId,
  }) {
    return _chatRemoteDatasource.getPaginatedChatRooms(
      userId,
      lastRoomId: lastRoomId,
      limit: limit,
    );
  }

  @override
  Stream<bool> getUserOnlineStatus(String userId) {
    return _chatRemoteDatasource.getUserOnlineStatus(userId);
  }

  @override
  Stream<List<ChatMessage>> listenToChatMessages(String roomId) {
    return _chatRemoteDatasource.listenToChatMessages(roomId);
  }

  @override
  Future<void> markMessageAsRead(String roomId, String messageId) {
    return _chatRemoteDatasource.markMessageAsRead(roomId, messageId);
  }

  @override
  Future<void> sendMessage(String roomId, ChatMessage message) {
    return _chatRemoteDatasource.sendMessage(message, roomId);
  }

  @override
  Future<void> updateUserLastSeen(String userId) {
    return _chatRemoteDatasource.updateUserLastSeen(userId);
  }

  @override
  Future<void> updateUserOnlineStatus(String userId, bool isOnline) {
    return _chatRemoteDatasource.updateUserOnlineStatus(userId, isOnline);
  }
}
