import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/groups/domain/entities/group_entity.dart';
import 'package:zapzap/features/groups/domain/usecases/create_group.dart';
import 'package:zapzap/features/groups/domain/usecases/get_groups.dart';
import 'package:zapzap/features/groups/presentation/providers/group_providers.dart';

// ---------------------------------------------------------------------------
// Groups List Notifier
// ---------------------------------------------------------------------------

final groupsNotifierProvider =
    StateNotifierProvider<GroupsNotifier, AsyncValue<List<GroupEntity>>>(
  (ref) => GroupsNotifier(
    getGroups: ref.watch(getGroupsUseCaseProvider),
    createGroup: ref.watch(createGroupUseCaseProvider),
  ),
);

class GroupsNotifier extends StateNotifier<AsyncValue<List<GroupEntity>>> {
  final GetGroups _getGroups;
  final CreateGroup _createGroup;

  GroupsNotifier({
    required GetGroups getGroups,
    required CreateGroup createGroup,
  })  : _getGroups = getGroups,
        _createGroup = createGroup,
        super(const AsyncValue.loading()) {
    loadGroups();
  }

  Future<void> loadGroups() async {
    state = const AsyncValue.loading();
    final result = await _getGroups(const NoParams());
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (groups) => state = AsyncValue.data(groups),
    );
  }

  Future<bool> createGroup({
    required String name,
    required List<String> selectedMembers,
  }) async {
    final result = await _createGroup(
      CreateGroupParams(name: name, selectedMembers: selectedMembers),
    );
    return result.fold(
      (failure) => false,
      (_) {
        loadGroups();
        return true;
      },
    );
  }
}
