import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/chat/domain/repositories/chat_repository.dart';

class SendMessage implements UseCase<void, SendMessageParams> {
  final ChatRepository repository;

  const SendMessage(this.repository);

  @override
  Future<Either<Failure, void>> call(SendMessageParams params) {
    return repository.sendMessage(
      contactId: params.contactId,
      contactName: params.contactName,
      text: params.text,
      type: params.type,
      repliedMessage: params.repliedMessage,
      repliedTo: params.repliedTo,
      repliedMessageType: params.repliedMessageType,
    );
  }
}

class SendMessageParams {
  final String contactId;
  final String contactName;
  final String text;
  final MessageEnum type;
  final String repliedMessage;
  final String repliedTo;
  final MessageEnum repliedMessageType;

  const SendMessageParams({
    required this.contactId,
    required this.contactName,
    required this.text,
    required this.type,
    this.repliedMessage = '',
    this.repliedTo = '',
    this.repliedMessageType = MessageEnum.text,
  });
}
