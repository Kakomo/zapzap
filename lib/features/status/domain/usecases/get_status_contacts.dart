import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/status/domain/entities/status_entity.dart';
import 'package:zapzap/features/status/domain/repositories/status_repository.dart';

class GetStatusContacts
    implements UseCase<List<StatusEntity>, NoParams> {
  final StatusRepository repository;

  const GetStatusContacts(this.repository);

  @override
  Future<Either<Failure, List<StatusEntity>>> call(NoParams params) {
    return repository.getStatuses();
  }
}
