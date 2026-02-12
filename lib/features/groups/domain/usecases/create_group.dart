import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/groups/domain/repositories/group_repository.dart';

class CreateGroup implements UseCase<void, CreateGroupParams> {
  final GroupRepository repository;

  const CreateGroup(this.repository);

  @override
  Future<Either<Failure, void>> call(CreateGroupParams params) {
    return repository.createGroup(
      name: params.name,
      selectedMembers: params.selectedMembers,
    );
  }
}

class CreateGroupParams {
  final String name;
  final List<String> selectedMembers;

  const CreateGroupParams({
    required this.name,
    required this.selectedMembers,
  });
}
