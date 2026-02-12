import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/groups/domain/entities/group_entity.dart';
import 'package:zapzap/features/groups/domain/repositories/group_repository.dart';

class GetGroups implements UseCase<List<GroupEntity>, NoParams> {
  final GroupRepository repository;

  const GetGroups(this.repository);

  @override
  Future<Either<Failure, List<GroupEntity>>> call(NoParams params) {
    return repository.getGroups();
  }
}
