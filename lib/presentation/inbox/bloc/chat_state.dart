import 'package:equatable/equatable.dart';
import 'package:rafigni_navigation_app/domain/entities/message_entity.dart';

enum ChatBlocStatus { initial, loading, success, error }

class ChatState extends Equatable {
  final List<MessageEntity> messages;
  final List<MessageEntity> conversations;
  final ChatBlocStatus messageStatus;
  final ChatBlocStatus conversationStatus;
  final String? errorMessage;

  const ChatState({
    this.messages = const [],
    this.conversations = const [],
    this.messageStatus = ChatBlocStatus.initial,
    this.conversationStatus = ChatBlocStatus.initial,
    this.errorMessage,
  });

  ChatState copyWith({
    List<MessageEntity>? messages,
    List<MessageEntity>? conversations,
    ChatBlocStatus? messageStatus,
    ChatBlocStatus? conversationStatus,
    String? errorMessage,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      conversations: conversations ?? this.conversations,
      messageStatus: messageStatus ?? this.messageStatus,
      conversationStatus: conversationStatus ?? this.conversationStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        messages,
        conversations,
        messageStatus,
        conversationStatus,
        errorMessage,
      ];
}
