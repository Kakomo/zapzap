import 'package:zapzap/contracts/status_contacts_contract.dart';
import 'package:zapzap/models/repositories/status_repository.dart';

class StatusContactsPresenter {
  final StatusContactsViewContract _view;
  final StatusRepository _repo = StatusRepository.instance;

  StatusContactsPresenter(this._view);

  void loadStatuses() {
    _view.showStatuses(_repo.getStatuses());
  }
}
