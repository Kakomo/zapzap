import 'package:zapzap/features/groups/domain/entities/group_entity.dart';

class GroupModel extends GroupEntity {
  const GroupModel({
    required super.senderId,
    required super.name,
    required super.groupId,
    required super.lastMessage,
    required super.groupPic,
    required super.membersUid,
    required super.timeSent,
  });

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'name': name,
      'groupId': groupId,
      'lastMessage': lastMessage,
      'groupPic': groupPic,
      'membersUid': membersUid,
      'timeSent': timeSent.millisecondsSinceEpoch,
    };
  }

  factory GroupModel.fromMap(Map<String, dynamic> map) {
    return GroupModel(
      senderId: map['senderId'] ?? '',
      name: map['name'] ?? '',
      groupId: map['groupId'] ?? '',
      lastMessage: map['lastMessage'] ?? '',
      groupPic: map['groupPic'] ?? '',
      membersUid: List<String>.from(map['membersUid'] ?? []),
      timeSent: DateTime.fromMillisecondsSinceEpoch(map['timeSent']),
    );
  }

  factory GroupModel.fromEntity(GroupEntity entity) {
    return GroupModel(
      senderId: entity.senderId,
      name: entity.name,
      groupId: entity.groupId,
      lastMessage: entity.lastMessage,
      groupPic: entity.groupPic,
      membersUid: entity.membersUid,
      timeSent: entity.timeSent,
    );
  }
}
