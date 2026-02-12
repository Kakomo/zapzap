import 'package:zapzap/features/status/domain/entities/status_entity.dart';

class StatusModel extends StatusEntity {
  const StatusModel({
    required super.uid,
    required super.username,
    required super.phoneNumber,
    required super.photoUrl,
    required super.profilePic,
    required super.statusId,
    required super.createdAt,
    required super.whoCanSee,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'username': username,
      'phoneNumber': phoneNumber,
      'photoUrl': photoUrl,
      'profilePic': profilePic,
      'statusId': statusId,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'whoCanSee': whoCanSee,
    };
  }

  factory StatusModel.fromMap(Map<String, dynamic> map) {
    return StatusModel(
      uid: map['uid'] ?? '',
      username: map['username'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      photoUrl: List<String>.from(map['photoUrl'] ?? []),
      profilePic: map['profilePic'] ?? '',
      statusId: map['statusId'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      whoCanSee: List<String>.from(map['whoCanSee'] ?? []),
    );
  }

  factory StatusModel.fromEntity(StatusEntity entity) {
    return StatusModel(
      uid: entity.uid,
      username: entity.username,
      phoneNumber: entity.phoneNumber,
      photoUrl: entity.photoUrl,
      profilePic: entity.profilePic,
      statusId: entity.statusId,
      createdAt: entity.createdAt,
      whoCanSee: entity.whoCanSee,
    );
  }
}
