import 'dart:convert';

class ChatMessage {
  final String id;
  final String senderId;
  final String recieverId;
  final String content;
  final DateTime timeStamp;

  final bool isRead;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.recieverId,
    required this.content,
    required this.timeStamp,
    this.isRead = false,
  });

  ChatMessage copyWith({
    String? id,
    String? senderId,
    String? recieverId,
    String? content,
    DateTime? timeStamp,
    bool? isRead,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      recieverId: recieverId ?? this.recieverId,
      content: content ?? this.content,
      timeStamp: timeStamp ?? this.timeStamp,
      isRead: isRead ?? this.isRead,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'senderId': senderId,
      'recieverId': recieverId,
      'content': content,
      'timeStamp': timeStamp.toIso8601String(),
      'isRead': isRead,
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] ?? '',
      senderId: map['senderId'] ?? '',
      recieverId: map['recieverId'] ?? '',
      content: map['content'] ?? '',
      timeStamp: DateTime.parse(map['timeStamp']),
      isRead: map['isRead'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory ChatMessage.fromJson(String source) =>
      ChatMessage.fromMap(json.decode(source));

  @override
  String toString() {
    return 'ChatMessage(id: $id, senderId: $senderId, recieverId: $recieverId, content: $content, timeStamp: $timeStamp, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ChatMessage &&
        other.id == id &&
        other.senderId == senderId &&
        other.recieverId == recieverId &&
        other.content == content &&
        other.timeStamp == timeStamp &&
        other.isRead == isRead;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        senderId.hashCode ^
        recieverId.hashCode ^
        content.hashCode ^
        timeStamp.hashCode ^
        isRead.hashCode;
  }
}
