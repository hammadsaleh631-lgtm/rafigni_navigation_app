import 'package:rafigni_navigation_app/domain/entities/message_entity.dart';

class MessageModel extends MessageEntity {
  const MessageModel({
    required super.id,
    required super.senderId,
    required super.receiverId,
    required super.content,
    required super.createdAt,
    super.isRead,
    super.senderName,
    super.senderAvatarUrl,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json, {String? currentUserId}) {
    final senderProfile = json['sender'] as Map<String, dynamic>?;
    final receiverProfile = json['receiver'] as Map<String, dynamic>?;
    
    // Determine which profile is the "other" person
    final senderId = json['sender_id'] as String;
    final isMe = senderId == currentUserId;
    final otherProfile = isMe ? receiverProfile : senderProfile;

    return MessageModel(
      id: json['id'] as String,
      senderId: senderId,
      receiverId: json['receiver_id'] as String,
      content: json['content'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      isRead: json['is_read'] as bool? ?? false,
      senderName: otherProfile?['name'] as String?,
      senderAvatarUrl: otherProfile?['avatar_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender_id': senderId,
      'receiver_id': receiverId,
      'content': content,
      'is_read': isRead,
    };
  }
}
