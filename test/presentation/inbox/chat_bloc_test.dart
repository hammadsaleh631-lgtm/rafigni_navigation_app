import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/services/logger_service.dart';
import 'package:rafigni_navigation_app/domain/repositories/chat_repository.dart';
import 'package:rafigni_navigation_app/domain/usecases/auth_usecases.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_bloc.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_event.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_state.dart';
import 'package:rafigni_navigation_app/domain/entities/message_entity.dart';
import 'package:rafigni_navigation_app/domain/entities/user_entity.dart';
import 'package:rafigni_navigation_app/core/usecases/usecase.dart';

class MockChatRepository extends Mock implements ChatRepository {}
class MockLoggerService extends Mock implements LoggerService {}
class MockGetCurrentUserUseCase extends Mock implements GetCurrentUserUseCase {}

void main() {
  late ChatBloc chatBloc;
  late MockChatRepository mockRepository;
  late MockLoggerService mockLogger;
  late MockGetCurrentUserUseCase mockGetCurrentUser;

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  setUp(() {
    mockRepository = MockChatRepository();
    mockLogger = MockLoggerService();
    mockGetCurrentUser = MockGetCurrentUserUseCase();
    chatBloc = ChatBloc(
      repository: mockRepository,
      logger: mockLogger,
      getCurrentUser: mockGetCurrentUser,
    );
  });

  tearDown(() {
    chatBloc.close();
  });

  group('ChatBloc Tests', () {
    test('initial state is correct', () {
      expect(chatBloc.state, const ChatState());
    });

    blocTest<ChatBloc, ChatState>(
      'emits success when getConversations is successful',
      build: () {
        when(() => mockRepository.getConversations())
            .thenAnswer((_) async => const Right([]));
        return chatBloc;
      },
      act: (bloc) => bloc.add(const ChatConversationsRequested()),
      expect: () => [
        const ChatState(conversationStatus: ChatBlocStatus.loading),
        const ChatState(
          conversations: [],
          conversationStatus: ChatBlocStatus.success,
        ),
      ],
    );

    blocTest<ChatBloc, ChatState>(
      'optimistic update when message is sent',
      build: () {
        when(() => mockRepository.sendMessage(any(), any()))
            .thenAnswer((_) async => const Right(null));
        when(() => mockGetCurrentUser(any()))
            .thenAnswer((_) async => const Right(UserEntity(id: 'me', email: 'me@test.com', name: 'Me')));
        return chatBloc;
      },
      act: (bloc) => bloc.add(const ChatMessageSent(
        receiverId: 'user-2',
        content: 'Hello',
      )),
      verify: (_) {
        verify(() => mockLogger.info('Message sent successfully')).called(1);
      },
    );
  });
}

