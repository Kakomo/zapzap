import 'package:zapzap/features/status/data/models/status_model.dart';

/// Interface para acesso remoto (Firebase Firestore).
/// Sera implementada quando Firebase for reativado.
abstract class StatusRemoteDataSource {
  Future<List<StatusModel>> getStatuses();
  Future<void> addStatus({
    required String username,
    required String photoUrl,
  });
}

// TODO: Implementar StatusRemoteDataSourceImpl quando Firebase for reativado
