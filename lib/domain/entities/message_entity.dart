import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;
  final DateTime createdAt;
  final bool isRead;

  final String? senderName;
  final String? senderAvatarUrl;

  const MessageEntity({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.createdAt,
    this.isRead = false,
    this.senderName,
    this.senderAvatarUrl,
  });

  @override
  List<Object?> get props => [id, senderId, receiverId, content, createdAt, isRead, senderName, senderAvatarUrl];
}
