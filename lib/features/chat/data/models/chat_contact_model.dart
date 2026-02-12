import 'package:zapzap/features/chat/domain/entities/chat_contact_entity.dart';

class ChatContactModel extends ChatContactEntity {
  const ChatContactModel({
    required super.name,
    required super.profilePic,
    required super.contactId,
    required super.timeSent,
    required super.lastMessage,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'profilePic': profilePic,
      'contactId': contactId,
      'timeSent': timeSent.millisecondsSinceEpoch,
      'lastMessage': lastMessage,
    };
  }

  factory ChatContactModel.fromMap(Map<String, dynamic> map) {
    return ChatContactModel(
      name: map['name'] ?? '',
      profilePic: map['profilePic'] ?? '',
      contactId: map['contactId'] ?? '',
      timeSent: DateTime.fromMillisecondsSinceEpoch(map['timeSent']),
      lastMessage: map['lastMessage'] ?? '',
    );
  }

  factory ChatContactModel.fromEntity(ChatContactEntity entity) {
    return ChatContactModel(
      name: entity.name,
      profilePic: entity.profilePic,
      contactId: entity.contactId,
      timeSent: entity.timeSent,
      lastMessage: entity.lastMessage,
    );
  }
}
