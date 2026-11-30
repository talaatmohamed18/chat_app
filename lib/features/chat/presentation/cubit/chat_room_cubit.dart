import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';

import '../../../auth/data/models/user_model.dart';
import '../../data/models/chat_message.dart';
import '../../data/repositories/chat_repository.dart';

part 'chat_room_state.dart';

class ChatRoomCubit extends Cubit<ChatRoomState> {
  final ChatRepository _chatRepository;
  StreamSubscription<List<ChatMessage>>? _messagesSubscription;

  ChatRoomCubit({required ChatRepository chatRepository})
    : _chatRepository = chatRepository,
      super(ChatRoomState());

  void init(String roomId) {
    emit(state.copyWith(status: ChatRoomStatus.loading, roomId: roomId));

    _messagesSubscription?.cancel();
    _messagesSubscription = _chatRepository
        .listenToChatMessages(roomId)
        .listen(
          (messages) {
            emit(
              state.copyWith(status: ChatRoomStatus.loaded, messages: messages),
            );
          },
          onError: (error) {
            emit(
              state.copyWith(
                status: ChatRoomStatus.error,
                error: error.toString(),
              ),
            );
          },
        );
  }

  Future<void> loadMoreMessages() async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(status: ChatRoomStatus.loadingMore));
    try {
      final lastMessageId = state.messages.isNotEmpty
          ? state.messages.last.id
          : null;

      final moreMessages = await _chatRepository.getPaginatedChatMessages(
        state.roomId!,
        lastMessageId: lastMessageId,
      );

      if (moreMessages.isEmpty) {
        emit(state.copyWith(status: ChatRoomStatus.loaded, hasMore: false));
        return;
      }

      emit(
        state.copyWith(
          status: ChatRoomStatus.loaded,
          messages: [...state.messages, ...moreMessages],
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(status: ChatRoomStatus.error, error: error.toString()),
      );
    }
  }

  Future<void> sendMessage({
    required String content,
    required User currentUser,
    required User otherUser,
  }) async {
    content = content.trim();
    if ((state.messageStatus?.isLoading ?? false) || content.isEmpty) return;
    emit(state.copyWith(messageStatus: MessageStatus.loading));

    try {
      final roomId = state.roomId!;
      final messageId = '${roomId}_${DateTime.now().millisecondsSinceEpoch}';

      final message = ChatMessage(
        id: messageId,
        senderId: currentUser.id,
        recieverId: otherUser.id,
        content: content,
        timeStamp: DateTime.now(),
      );

      await _chatRepository.sendMessage(roomId, message);

      emit(state.copyWith(messageStatus: MessageStatus.sent));
    } catch (error) {
      emit(
        state.copyWith(
          error: error.toString(),
          messageStatus: MessageStatus.failed,
        ),
      );
    }
  }

  Future<void> markMessageAsRead(String messageId) async {
    try {
      await _chatRepository.markMessageAsRead(state.roomId!, messageId);
    } catch (error) {
      emit(state.copyWith(error: error.toString()));
    }
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}
