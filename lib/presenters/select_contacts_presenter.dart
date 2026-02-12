import 'package:zapzap/contracts/select_contacts_contract.dart';
import 'package:zapzap/models/repositories/contact_repository.dart';

class SelectContactsPresenter {
  final SelectContactsViewContract _view;
  final SelectContactRepository _repo = SelectContactRepository();

  SelectContactsPresenter(this._view);

  void loadContacts() {
    _view.showContacts(_repo.getContacts());
  }

  void searchContacts(String query) {
    _view.showContacts(_repo.searchContacts(query));
  }
}
