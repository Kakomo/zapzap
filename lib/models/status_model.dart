class Status {
  final String uid;
  final String username;
  final String phoneNumber;
  final List<String> photoUrl;
  final String profilePic;
  final String statusId;
  final DateTime createdAt;
  final List<String> whoCanSee;

  const Status({
    required this.uid,
    required this.username,
    required this.phoneNumber,
    required this.photoUrl,
    required this.profilePic,
    required this.statusId,
    required this.createdAt,
    required this.whoCanSee,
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

  factory Status.fromMap(Map<String, dynamic> map) {
    return Status(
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
}
