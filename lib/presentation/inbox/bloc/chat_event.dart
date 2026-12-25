import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class ChatMessagesSubscriptionRequested extends ChatEvent {
  final String otherUserId;
  const ChatMessagesSubscriptionRequested(this.otherUserId);

  @override
  List<Object?> get props => [otherUserId];
}

class ChatMessageSent extends ChatEvent {
  final String receiverId;
  final String content;
  const ChatMessageSent({required this.receiverId, required this.content});

  @override
  List<Object?> get props => [receiverId, content];
}

class ChatConversationsRequested extends ChatEvent {
  const ChatConversationsRequested();
}

class ChatConversationsSubscriptionRequested extends ChatEvent {
  const ChatConversationsSubscriptionRequested();
}

class UpdateConversationsInternally extends ChatEvent {
  final List<dynamic> conversations;
  const UpdateConversationsInternally(this.conversations);

  @override
  List<Object?> get props => [conversations];
}

class UpdateMessagesInternally extends ChatEvent {
  final List<dynamic> messages; // Using dynamic because of MessageEntity visibility in BLoC
  const UpdateMessagesInternally(this.messages);

  @override
  List<Object?> get props => [messages];
}
