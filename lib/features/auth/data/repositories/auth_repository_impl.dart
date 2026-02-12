import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/exceptions.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:zapzap/features/auth/domain/entities/user_entity.dart';
import 'package:zapzap/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, String>> signInWithPhone(String phoneNumber) async {
    try {
      final verificationId = await localDataSource.signInWithPhone(phoneNumber);
      return Right(verificationId);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> verifyOTP({
    required String verificationId,
    required String userOTP,
  }) async {
    try {
      await localDataSource.verifyOTP(
        verificationId: verificationId,
        userOTP: userOTP,
      );
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveUserData({
    required String name,
    required String? profilePicPath,
  }) async {
    try {
      await localDataSource.saveUserData(
        name: name,
        profilePicPath: profilePicPath,
      );
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final user = await localDataSource.getCurrentUser();
      return Right(user);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setUserState(bool isOnline) async {
    try {
      await localDataSource.setUserState(isOnline);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
