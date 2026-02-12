import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/auth/domain/repositories/auth_repository.dart';

class SignInWithPhone implements UseCase<String, SignInWithPhoneParams> {
  final AuthRepository repository;

  const SignInWithPhone(this.repository);

  @override
  Future<Either<Failure, String>> call(SignInWithPhoneParams params) {
    return repository.signInWithPhone(params.phoneNumber);
  }
}

class SignInWithPhoneParams {
  final String phoneNumber;
  const SignInWithPhoneParams({required this.phoneNumber});
}
