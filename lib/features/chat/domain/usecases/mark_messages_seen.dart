import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/chat/domain/repositories/chat_repository.dart';

class MarkMessagesSeen implements UseCase<void, MarkMessagesSeenParams> {
  final ChatRepository repository;

  const MarkMessagesSeen(this.repository);

  @override
  Future<Either<Failure, void>> call(MarkMessagesSeenParams params) {
    return repository.markMessagesSeen(params.contactId);
  }
}

class MarkMessagesSeenParams {
  final String contactId;
  const MarkMessagesSeenParams({required this.contactId});
}
