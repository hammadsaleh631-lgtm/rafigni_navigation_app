import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';
import 'package:rafigni_navigation_app/data/datasources/chat_remote_data_source.dart';
import 'package:rafigni_navigation_app/domain/entities/message_entity.dart';
import 'package:rafigni_navigation_app/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(String otherUserId) async {
    try {
      final messages = await remoteDataSource.getMessages(otherUserId);
      return Right(messages);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage(String receiverId, String content) async {
    try {
      await remoteDataSource.sendMessage(receiverId, content);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<List<MessageEntity>> watchMessages(String otherUserId) {
    return remoteDataSource.watchMessages(otherUserId).map((models) => models.cast<MessageEntity>());
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> getConversations() async {
    try {
      final conversations = await remoteDataSource.getConversations();
      return Right(conversations);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<List<MessageEntity>> watchConversations() {
    return remoteDataSource.watchConversations().map((models) => models.cast<MessageEntity>());
  }
}
