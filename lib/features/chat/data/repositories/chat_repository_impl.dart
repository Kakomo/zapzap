import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/error/exceptions.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:zapzap/features/chat/domain/entities/chat_contact_entity.dart';
import 'package:zapzap/features/chat/domain/entities/message_entity.dart';
import 'package:zapzap/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatLocalDataSource localDataSource;

  ChatRepositoryImpl({required this.localDataSource});

  @override
  String get currentUserId => localDataSource.currentUserId;

  @override
  Future<Either<Failure, List<ChatContactEntity>>> getContacts() async {
    try {
      final contacts = await localDataSource.getContacts();
      return Right(contacts);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(String contactId) async {
    try {
      final messages = await localDataSource.getMessages(contactId);
      return Right(messages);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) async {
    try {
      await localDataSource.sendMessage(
        contactId: contactId,
        contactName: contactName,
        text: text,
        type: type,
        repliedMessage: repliedMessage,
        repliedTo: repliedTo,
        repliedMessageType: repliedMessageType,
      );
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> markMessagesSeen(String contactId) async {
    try {
      await localDataSource.markMessagesSeen(contactId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
