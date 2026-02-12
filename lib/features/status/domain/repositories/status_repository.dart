import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/status/domain/entities/status_entity.dart';

abstract class StatusRepository {
  Future<Either<Failure, List<StatusEntity>>> getStatuses();
  Future<Either<Failure, void>> addStatus({
    required String username,
    required String photoUrl,
  });
}
