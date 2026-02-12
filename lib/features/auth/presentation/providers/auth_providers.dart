import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:zapzap/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:zapzap/features/auth/domain/repositories/auth_repository.dart';
import 'package:zapzap/features/auth/domain/usecases/sign_in_with_phone.dart';
import 'package:zapzap/features/auth/domain/usecases/verify_otp.dart';
import 'package:zapzap/features/auth/domain/usecases/save_user_data.dart';

// ---------------------------------------------------------------------------
// Data Sources
// ---------------------------------------------------------------------------

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  return AuthLocalDataSourceImpl();
});

// ---------------------------------------------------------------------------
// Repository
// ---------------------------------------------------------------------------

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    localDataSource: ref.watch(authLocalDataSourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Use Cases
// ---------------------------------------------------------------------------

final signInWithPhoneUseCaseProvider = Provider<SignInWithPhone>((ref) {
  return SignInWithPhone(ref.watch(authRepositoryProvider));
});

final verifyOTPUseCaseProvider = Provider<VerifyOTP>((ref) {
  return VerifyOTP(ref.watch(authRepositoryProvider));
});

final saveUserDataUseCaseProvider = Provider<SaveUserData>((ref) {
  return SaveUserData(ref.watch(authRepositoryProvider));
});
