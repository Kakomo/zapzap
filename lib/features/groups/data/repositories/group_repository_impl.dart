import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/error/exceptions.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/chat/domain/entities/message_entity.dart';
import 'package:zapzap/features/groups/data/datasources/group_local_data_source.dart';
import 'package:zapzap/features/groups/domain/entities/group_entity.dart';
import 'package:zapzap/features/groups/domain/repositories/group_repository.dart';

class GroupRepositoryImpl implements GroupRepository {
  final GroupLocalDataSource localDataSource;

  GroupRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<GroupEntity>>> getGroups() async {
    try {
      final groups = await localDataSource.getGroups();
      return Right(groups);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> getGroupMessages(
      String groupId) async {
    try {
      final messages = await localDataSource.getGroupMessages(groupId);
      return Right(messages);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> createGroup({
    required String name,
    required List<String> selectedMembers,
  }) async {
    try {
      await localDataSource.createGroup(
        name: name,
        selectedMembers: selectedMembers,
      );
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> sendGroupMessage({
    required String groupId,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) async {
    try {
      await localDataSource.sendGroupMessage(
        groupId: groupId,
        text: text,
        type: type,
        repliedMessage: repliedMessage,
        repliedTo: repliedTo,
        repliedMessageType: repliedMessageType,
      );
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
