import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/chat/domain/entities/message_entity.dart';
import 'package:zapzap/features/groups/domain/entities/group_entity.dart';

abstract class GroupRepository {
  Future<Either<Failure, List<GroupEntity>>> getGroups();

  Future<Either<Failure, List<MessageEntity>>> getGroupMessages(
      String groupId);

  Future<Either<Failure, void>> createGroup({
    required String name,
    required List<String> selectedMembers,
  });

  Future<Either<Failure, void>> sendGroupMessage({
    required String groupId,
    required String text,
    required MessageEnum type,
    String repliedMessage,
    String repliedTo,
    MessageEnum repliedMessageType,
  });
}
