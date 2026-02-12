import 'package:flutter/foundation.dart';
import 'package:zapzap/models/repositories/status_repository.dart';
import 'package:zapzap/models/status_model.dart';

class StatusController extends ChangeNotifier {
  final StatusRepository _repo = StatusRepository();

  List<Status> get statuses => _repo.getStatuses();

  void addStatus({required String username, required String photoUrl}) {
    _repo.addStatus(username: username, photoUrl: photoUrl);
    notifyListeners();
  }
}
