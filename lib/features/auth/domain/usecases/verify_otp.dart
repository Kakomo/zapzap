import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/auth/domain/repositories/auth_repository.dart';

class VerifyOTP implements UseCase<void, VerifyOTPParams> {
  final AuthRepository repository;

  const VerifyOTP(this.repository);

  @override
  Future<Either<Failure, void>> call(VerifyOTPParams params) {
    return repository.verifyOTP(
      verificationId: params.verificationId,
      userOTP: params.userOTP,
    );
  }
}

class VerifyOTPParams {
  final String verificationId;
  final String userOTP;

  const VerifyOTPParams({
    required this.verificationId,
    required this.userOTP,
  });
}
