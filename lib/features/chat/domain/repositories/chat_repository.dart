import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/chat/domain/entities/chat_contact_entity.dart';
import 'package:zapzap/features/chat/domain/entities/message_entity.dart';

abstract class ChatRepository {
  String get currentUserId;

  Future<Either<Failure, List<ChatContactEntity>>> getContacts();

  Future<Either<Failure, List<MessageEntity>>> getMessages(String contactId);

  Future<Either<Failure, void>> sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
    String repliedMessage,
    String repliedTo,
    MessageEnum repliedMessageType,
  });

  Future<Either<Failure, void>> markMessagesSeen(String contactId);
}
