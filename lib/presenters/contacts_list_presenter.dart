import 'package:zapzap/contracts/contacts_list_contract.dart';
import 'package:zapzap/models/repositories/chat_repository.dart';

class ContactsListPresenter {
  final ContactsListViewContract _view;
  final ChatRepository _repo = ChatRepository.instance;

  ContactsListPresenter(this._view);

  void loadContacts() {
    _view.showContacts(_repo.getContacts());
  }
}
