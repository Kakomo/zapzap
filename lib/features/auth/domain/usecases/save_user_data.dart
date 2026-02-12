import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/auth/domain/repositories/auth_repository.dart';

class SaveUserData implements UseCase<void, SaveUserDataParams> {
  final AuthRepository repository;

  const SaveUserData(this.repository);

  @override
  Future<Either<Failure, void>> call(SaveUserDataParams params) {
    return repository.saveUserData(
      name: params.name,
      profilePicPath: params.profilePicPath,
    );
  }
}

class SaveUserDataParams {
  final String name;
  final String? profilePicPath;

  const SaveUserDataParams({
    required this.name,
    this.profilePicPath,
  });
}
