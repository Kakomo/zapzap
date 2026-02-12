import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/chat/domain/entities/chat_contact_entity.dart';
import 'package:zapzap/features/chat/domain/repositories/chat_repository.dart';

class GetContacts implements UseCase<List<ChatContactEntity>, NoParams> {
  final ChatRepository repository;

  const GetContacts(this.repository);

  @override
  Future<Either<Failure, List<ChatContactEntity>>> call(NoParams params) {
    return repository.getContacts();
  }
}
