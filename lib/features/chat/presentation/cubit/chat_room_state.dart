part of 'chat_room_cubit.dart';

enum ChatRoomStatus { initial, loading, loadingMore, loaded, error }

enum MessageStatus { loading, sent, failed }

extension MessageStatusX on MessageStatus {
  bool get isLoading => this == MessageStatus.loading;
  bool get isSent => this == MessageStatus.sent;
  bool get isFailed => this == MessageStatus.failed;
}

extension ChatRoomStatusX on ChatRoomState {
  bool get isInitial => status == ChatRoomStatus.initial;
  bool get isLoading => status == ChatRoomStatus.loading;
  bool get isLoadingMore => status == ChatRoomStatus.loadingMore;
  bool get isLoaded => status == ChatRoomStatus.loaded;
  bool get isError => status == ChatRoomStatus.error;
}

@immutable
class ChatRoomState {
  final ChatRoomStatus status;
  final MessageStatus? messageStatus;
  final String? roomId;
  final List<ChatMessage> messages;
  final bool hasMore;
  final String? error;

  const ChatRoomState({
    this.status = ChatRoomStatus.initial,
    this.messageStatus,
    this.roomId,
    this.messages = const [],
    this.hasMore = true,
    this.error,
  });

  ChatRoomState copyWith({
    ChatRoomStatus? status,
    List<ChatMessage>? messages,
    MessageStatus? messageStatus,
    String? roomId,
    bool? hasMore,
    String? error,
  }) {
    return ChatRoomState(
      status: status ?? this.status,
      messages: messages ?? this.messages,
      messageStatus: messageStatus ?? this.messageStatus,
      roomId: roomId ?? this.roomId,
      hasMore: hasMore ?? this.hasMore,
      error: error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ChatRoomState &&
        other.status == status &&
        other.messageStatus == messageStatus &&
        other.roomId == roomId &&
        listEquals(other.messages, messages) &&
        other.hasMore == hasMore &&
        other.error == error;
  }

  @override
  int get hashCode {
    return status.hashCode ^
        messageStatus.hashCode ^
        roomId.hashCode ^
        messages.hashCode ^
        hasMore.hashCode ^
        error.hashCode;
  }
}
