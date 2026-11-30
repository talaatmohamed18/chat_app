import 'package:chat_app/core/services/remote_database_service.dart';
import 'package:chat_app/features/auth/data/models/user_model.dart';
import 'package:chat_app/features/chat/data/models/chat_message.dart';
import 'package:chat_app/features/chat/data/models/chat_room.dart';

abstract class ChatRemoteDatasource {
  // Home
  Stream<List<ChatRoom>> getChatRooms(String userId);
  Future<List<ChatRoom>> getPaginatedChatRooms(
    String userId, {
    int limit = 10,
    String? lastRoomId,
  });
  // Chat Room
  Future<ChatRoom> createChat({
    required User targetUser,
    required User currentUser,
  });
  Future<void> sendMessage(ChatMessage message, String roomId);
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

class ChatRemoteDatasourceImpl implements ChatRemoteDatasource {
  final RemoteDatabaseService _remoteDatabaseService;
  ChatRemoteDatasourceImpl({
    required RemoteDatabaseService remoteDatabaseService,
  }) : _remoteDatabaseService = remoteDatabaseService;

  // Chat Room
  Future<bool> _checkIfChatExists({
    required User targetUser,
    required User currentUser,
  }) async {
    final chatRoom = await _remoteDatabaseService.getCollectionPaginated(
      'chatRooms',
      ChatRoom.fromMap,
      queryBuilder: (query) => query.where(
        'participantIds',
        arrayContains: [currentUser.id, targetUser.id],
      ),
    );

    return chatRoom.isNotEmpty;
  }

  @override
  Future<ChatRoom> createChat({
    required User targetUser,
    required User currentUser,
  }) async {
    final isExists = await _checkIfChatExists(
      currentUser: currentUser,
      targetUser: targetUser,
    );

    if (isExists) throw Exception('Chat already exists');

    final chatRoomId = "${currentUser.id}_${targetUser.id}";

    final chatRoom = ChatRoom(
      id: chatRoomId,
      participantIds: [currentUser.id, targetUser.id],
      participants: {currentUser.id: currentUser, targetUser.id: targetUser},
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await _remoteDatabaseService.set(
      'chatRooms/$chatRoomId',
      chatRoom.toMap(),
      (data) => data,
    );
    return chatRoom;
  }

  @override
  Future<void> sendMessage(ChatMessage message, String roomId) async {
    await _remoteDatabaseService.set(
      'chatRooms/$roomId/messages/${message.id}',
      message,
      (message) => message.toMap(),
    );

    await _remoteDatabaseService.update('chatRooms/$roomId', {
      'lastMessage': message.toMap(),
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  @override
  Stream<List<ChatMessage>> listenToChatMessages(String roomId) {
    return _remoteDatabaseService.watchCollection(
      'chatRooms/$roomId/messages',
      ChatMessage.fromMap,
      queryBuilder: (query) => query.orderBy('timeStamp', descending: true),
    );
  }

  @override
  Future<List<ChatMessage>> getPaginatedChatMessages(
    String roomId, {
    int limit = 10,
    String? lastMessageId,
  }) async {
    final lastDoc = lastMessageId != null
        ? await _remoteDatabaseService.getDocument(
            'chatRooms/$roomId/messages/$lastMessageId',
          )
        : null;

    return _remoteDatabaseService.getCollectionPaginated(
      'chatRooms/$roomId/messages',
      ChatMessage.fromMap,
      queryBuilder: (query) =>
          query.orderBy('timeStamp', descending: true).limit(limit),
      startAfterDocument: lastDoc,
    );
  }

  // Home
  @override
  Stream<List<ChatRoom>> getChatRooms(String userId) {
    return _remoteDatabaseService.watchCollection(
      'chatRooms',
      ChatRoom.fromMap,
      queryBuilder: (query) => query
          .where('participantIds', arrayContains: userId)
          .orderBy('updatedAt', descending: true),
    );
  }

  @override
  Future<List<ChatRoom>> getPaginatedChatRooms(
    String userId, {
    int limit = 10,
    String? lastRoomId,
  }) async {
    final lastDoc = lastRoomId != null
        ? await _remoteDatabaseService.getDocument('chatRooms/$lastRoomId')
        : null;

    return _remoteDatabaseService.getCollectionPaginated(
      'chatRooms',
      ChatRoom.fromMap,
      queryBuilder: (query) => query
          .where('participantIds', arrayContains: userId)
          .orderBy('updatedAt', descending: true)
          .limit(limit),
      startAfterDocument: lastDoc,
    );
  }

  // Message Status
  @override
  Future<void> markMessageAsRead(String roomId, String messageId) {
    // Implementation depends on your message structure
    // You might need to update both the message and the chat room
    throw UnimplementedError();
  }

  // User Status
  @override
  Stream<bool> getUserOnlineStatus(String userId) {
    return _remoteDatabaseService
        .watchDocument('users/$userId')
        .map((data) => data?['isOnline'] ?? false);
  }

  @override
  Future<void> updateUserOnlineStatus(String userId, bool isOnline) {
    return _remoteDatabaseService.update('users/$userId', {
      'isOnline': isOnline,
      'lastSeen': DateTime.now().toIso8601String(),
    });
  }

  @override
  Future<void> updateUserLastSeen(String userId) {
    return _remoteDatabaseService.update('users/$userId', {
      'lastSeen': DateTime.now().toIso8601String(),
    });
  }
}
