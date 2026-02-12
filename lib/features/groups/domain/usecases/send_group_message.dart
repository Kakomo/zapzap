import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/groups/domain/repositories/group_repository.dart';

class SendGroupMessage implements UseCase<void, SendGroupMessageParams> {
  final GroupRepository repository;

  const SendGroupMessage(this.repository);

  @override
  Future<Either<Failure, void>> call(SendGroupMessageParams params) {
    return repository.sendGroupMessage(
      groupId: params.groupId,
      text: params.text,
      type: params.type,
      repliedMessage: params.repliedMessage,
      repliedTo: params.repliedTo,
      repliedMessageType: params.repliedMessageType,
    );
  }
}

class SendGroupMessageParams {
  final String groupId;
  final String text;
  final MessageEnum type;
  final String repliedMessage;
  final String repliedTo;
  final MessageEnum repliedMessageType;

  const SendGroupMessageParams({
    required this.groupId,
    required this.text,
    required this.type,
    this.repliedMessage = '',
    this.repliedTo = '',
    this.repliedMessageType = MessageEnum.text,
  });
}
