class StatusEntity {
  final String uid;
  final String username;
  final String phoneNumber;
  final List<String> photoUrl;
  final String profilePic;
  final String statusId;
  final DateTime createdAt;
  final List<String> whoCanSee;

  const StatusEntity({
    required this.uid,
    required this.username,
    required this.phoneNumber,
    required this.photoUrl,
    required this.profilePic,
    required this.statusId,
    required this.createdAt,
    required this.whoCanSee,
  });
}
