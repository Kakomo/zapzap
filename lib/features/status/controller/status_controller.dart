import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/status/repository/status_repository.dart';
import 'package:zapzap/models/status_model.dart';

class StatusNotifier extends StateNotifier<List<Status>> {
  final StatusRepository _repo;

  StatusNotifier(this._repo) : super(_repo.getStatuses());

  void addStatus({required String username, required String photoUrl}) {
    _repo.addStatus(username: username, photoUrl: photoUrl);
    state = _repo.getStatuses();
  }

  void refresh() {
    state = _repo.getStatuses();
  }
}

final statusProvider =
    StateNotifierProvider<StatusNotifier, List<Status>>((ref) {
  final repo = ref.watch(statusRepositoryProvider);
  return StatusNotifier(repo);
});
