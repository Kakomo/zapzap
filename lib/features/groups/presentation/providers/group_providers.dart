import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/groups/data/datasources/group_local_data_source.dart';
import 'package:zapzap/features/groups/data/repositories/group_repository_impl.dart';
import 'package:zapzap/features/groups/domain/repositories/group_repository.dart';
import 'package:zapzap/features/groups/domain/usecases/get_groups.dart';
import 'package:zapzap/features/groups/domain/usecases/create_group.dart';
import 'package:zapzap/features/groups/domain/usecases/send_group_message.dart';

// ---------------------------------------------------------------------------
// Data Sources
// ---------------------------------------------------------------------------

final groupLocalDataSourceProvider = Provider<GroupLocalDataSource>((ref) {
  return GroupLocalDataSourceImpl();
});

// ---------------------------------------------------------------------------
// Repository
// ---------------------------------------------------------------------------

final groupRepositoryProvider = Provider<GroupRepository>((ref) {
  return GroupRepositoryImpl(
    localDataSource: ref.watch(groupLocalDataSourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Use Cases
// ---------------------------------------------------------------------------

final getGroupsUseCaseProvider = Provider<GetGroups>((ref) {
  return GetGroups(ref.watch(groupRepositoryProvider));
});

final createGroupUseCaseProvider = Provider<CreateGroup>((ref) {
  return CreateGroup(ref.watch(groupRepositoryProvider));
});

final sendGroupMessageUseCaseProvider = Provider<SendGroupMessage>((ref) {
  return SendGroupMessage(ref.watch(groupRepositoryProvider));
});
