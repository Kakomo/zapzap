import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/chat/domain/entities/message_entity.dart';
import 'package:zapzap/features/chat/domain/repositories/chat_repository.dart';

class GetMessages implements UseCase<List<MessageEntity>, GetMessagesParams> {
  final ChatRepository repository;

  const GetMessages(this.repository);

  @override
  Future<Either<Failure, List<MessageEntity>>> call(GetMessagesParams params) {
    return repository.getMessages(params.contactId);
  }
}

class GetMessagesParams {
  final String contactId;
  const GetMessagesParams({required this.contactId});
}
