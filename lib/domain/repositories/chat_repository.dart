import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';
import 'package:rafigni_navigation_app/domain/entities/message_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<MessageEntity>>> getMessages(String otherUserId);
  Future<Either<Failure, void>> sendMessage(String receiverId, String content);
  Stream<List<MessageEntity>> watchMessages(String otherUserId);
  Future<Either<Failure, List<MessageEntity>>> getConversations();
  Stream<List<MessageEntity>> watchConversations();
}
