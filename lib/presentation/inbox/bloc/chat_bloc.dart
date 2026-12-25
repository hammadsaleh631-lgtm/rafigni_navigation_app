import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafigni_navigation_app/domain/entities/message_entity.dart';
import 'package:rafigni_navigation_app/domain/repositories/chat_repository.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_event.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_state.dart';
import 'package:rafigni_navigation_app/core/services/logger_service.dart';
import 'package:rafigni_navigation_app/domain/usecases/auth_usecases.dart';
import 'package:rafigni_navigation_app/core/usecases/usecase.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository repository;
  final LoggerService logger;
  final GetCurrentUserUseCase getCurrentUser;
  StreamSubscription? _messagesSubscription;
  StreamSubscription? _conversationsSubscription;

  ChatBloc({
    required this.repository,
    required this.logger,
    required this.getCurrentUser,
  }) : super(const ChatState()) {
    on<ChatMessagesSubscriptionRequested>(_onSubscriptionRequested);
    on<ChatConversationsSubscriptionRequested>(_onConversationsSubscriptionRequested);
    on<ChatMessageSent>(_onMessageSent);
    on<ChatConversationsRequested>(_onConversationsRequested);
    on<UpdateMessagesInternally>((event, emit) {
      emit(state.copyWith(
        messages: event.messages.cast<MessageEntity>(),
        messageStatus: ChatBlocStatus.success,
      ));
    });
    on<UpdateConversationsInternally>((event, emit) {
      emit(state.copyWith(
        conversations: event.conversations.cast<MessageEntity>(),
        conversationStatus: ChatBlocStatus.success,
      ));
    });
  }

  Future<void> _onSubscriptionRequested(
    ChatMessagesSubscriptionRequested event,
    Emitter<ChatState> emit,
  ) async {
    emit(state.copyWith(messageStatus: ChatBlocStatus.loading));
    await _messagesSubscription?.cancel();
    
    final initialResult = await repository.getMessages(event.otherUserId);
    initialResult.fold(
      (failure) {
        logger.error('Failed to fetch initial messages', error: failure.message);
        emit(state.copyWith(
          messageStatus: ChatBlocStatus.error,
          errorMessage: failure.message,
        ));
      },
      (messages) => emit(state.copyWith(
        messages: messages,
        messageStatus: ChatBlocStatus.success,
      )),
    );

    _messagesSubscription = repository.watchMessages(event.otherUserId).listen(
      (messages) {
        add(UpdateMessagesInternally(messages));
      },
      onError: (error) {
        logger.error('Message subscription error', error: error);
      },
    );
  }

  Future<void> _onMessageSent(
    ChatMessageSent event,
    Emitter<ChatState> emit,
  ) async {
    final result = await repository.sendMessage(event.receiverId, event.content);
    
    final userResult = await getCurrentUser(NoParams());
    final senderId = userResult.fold((_) => 'system', (user) => user?.id ?? 'system');

    result.fold(
      (failure) {
        logger.error('Failed to send message', error: failure.message);
        emit(state.copyWith(
          messageStatus: ChatBlocStatus.error,
          errorMessage: failure.message,
        ));
      },
      (_) {
        logger.info('Message sent successfully');
        // Optimistic update
        final currentMessages = state.messages;
        final newMessage = MessageEntity(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          senderId: senderId,
          receiverId: event.receiverId,
          content: event.content,
          createdAt: DateTime.now(),
        );
        emit(state.copyWith(
          messages: [...currentMessages, newMessage],
          messageStatus: ChatBlocStatus.success,
        ));
      },
    );
  }

  Future<void> _onConversationsRequested(
    ChatConversationsRequested event,
    Emitter<ChatState> emit,
  ) async {
    if (state.conversations.isEmpty) {
      emit(state.copyWith(conversationStatus: ChatBlocStatus.loading));
    }
    final result = await repository.getConversations();
    result.fold(
      (failure) {
        logger.error('Failed to fetch conversations', error: failure.message);
        emit(state.copyWith(
          conversationStatus: ChatBlocStatus.error,
          errorMessage: failure.message,
        ));
      },
      (conversations) => emit(state.copyWith(
        conversations: conversations,
        conversationStatus: ChatBlocStatus.success,
      )),
    );
  }

  Future<void> _onConversationsSubscriptionRequested(
    ChatConversationsSubscriptionRequested event,
    Emitter<ChatState> emit,
  ) async {
    if (state.conversations.isEmpty) {
      emit(state.copyWith(conversationStatus: ChatBlocStatus.loading));
    }
    
    // Initial fetch
    final initialResult = await repository.getConversations();
    initialResult.fold(
      (failure) {
        logger.error('Failed to fetch initial conversations', error: failure.message);
        emit(state.copyWith(
          conversationStatus: ChatBlocStatus.error,
          errorMessage: failure.message,
        ));
      },
      (conversations) => emit(state.copyWith(
        conversations: conversations,
        conversationStatus: ChatBlocStatus.success,
      )),
    );

    await _conversationsSubscription?.cancel();
    _conversationsSubscription = repository.watchConversations().listen(
      (conversations) {
        add(UpdateConversationsInternally(conversations));
      },
      onError: (error) {
        logger.error('Conversations subscription error', error: error);
      },
    );
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    _conversationsSubscription?.cancel();
    return super.close();
  }
}


