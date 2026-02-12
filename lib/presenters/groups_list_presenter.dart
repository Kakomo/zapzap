import 'package:zapzap/contracts/groups_list_contract.dart';
import 'package:zapzap/models/repositories/group_repository.dart';

class GroupsListPresenter {
  final GroupsListViewContract _view;
  final GroupRepository _repo = GroupRepository.instance;

  GroupsListPresenter(this._view);

  void loadGroups() {
    _view.showGroups(_repo.getGroups());
  }
}
