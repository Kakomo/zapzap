import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/status/data/datasources/status_local_data_source.dart';
import 'package:zapzap/features/status/data/repositories/status_repository_impl.dart';
import 'package:zapzap/features/status/domain/repositories/status_repository.dart';
import 'package:zapzap/features/status/domain/usecases/get_status_contacts.dart';

// ---------------------------------------------------------------------------
// Data Sources
// ---------------------------------------------------------------------------

final statusLocalDataSourceProvider = Provider<StatusLocalDataSource>((ref) {
  return StatusLocalDataSourceImpl();
});

// ---------------------------------------------------------------------------
// Repository
// ---------------------------------------------------------------------------

final statusRepositoryProvider = Provider<StatusRepository>((ref) {
  return StatusRepositoryImpl(
    localDataSource: ref.watch(statusLocalDataSourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Use Cases
// ---------------------------------------------------------------------------

final getStatusContactsUseCaseProvider = Provider<GetStatusContacts>((ref) {
  return GetStatusContacts(ref.watch(statusRepositoryProvider));
});
