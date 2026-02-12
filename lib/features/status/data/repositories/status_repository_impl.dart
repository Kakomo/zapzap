import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/exceptions.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/status/data/datasources/status_local_data_source.dart';
import 'package:zapzap/features/status/domain/entities/status_entity.dart';
import 'package:zapzap/features/status/domain/repositories/status_repository.dart';

class StatusRepositoryImpl implements StatusRepository {
  final StatusLocalDataSource localDataSource;

  StatusRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<StatusEntity>>> getStatuses() async {
    try {
      final statuses = await localDataSource.getStatuses();
      return Right(statuses);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> addStatus({
    required String username,
    required String photoUrl,
  }) async {
    try {
      await localDataSource.addStatus(
        username: username,
        photoUrl: photoUrl,
      );
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
