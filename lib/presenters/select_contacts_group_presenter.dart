import 'package:zapzap/contracts/select_contacts_group_contract.dart';
import 'package:zapzap/models/repositories/contact_repository.dart';

class SelectContactsGroupPresenter {
  final SelectContactsGroupViewContract _view;
  final SelectContactRepository _repo = SelectContactRepository();

  final List<String> _selectedIds = [];
  List<String> get selectedIds => List.unmodifiable(_selectedIds);

  SelectContactsGroupPresenter(this._view);

  void loadContacts() {
    _view.showContacts(_repo.getContacts());
  }

  void toggleSelection(String id) {
    if (_selectedIds.contains(id)) {
      _selectedIds.remove(id);
    } else {
      _selectedIds.add(id);
    }
    _view.updateSelection(List.unmodifiable(_selectedIds));
  }
}
