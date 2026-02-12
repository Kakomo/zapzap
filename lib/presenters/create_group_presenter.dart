import 'package:zapzap/contracts/create_group_contract.dart';
import 'package:zapzap/models/repositories/group_repository.dart';

class CreateGroupPresenter {
  final CreateGroupViewContract _view;
  final GroupRepository _repo = GroupRepository.instance;

  CreateGroupPresenter(this._view);

  void createGroup({required String name, required List<String> members}) {
    if (name.isEmpty) {
      _view.showError('Digite o nome do grupo');
      return;
    }
    if (members.isEmpty) {
      _view.showError('Selecione pelo menos 1 membro');
      return;
    }
    _repo.createGroup(name: name, selectedMembers: members);
    _view.closeScreen();
  }
}
