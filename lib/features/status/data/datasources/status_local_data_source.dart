import 'package:uuid/uuid.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/features/status/data/models/status_model.dart';

abstract class StatusLocalDataSource {
  Future<List<StatusModel>> getStatuses();
  Future<void> addStatus({
    required String username,
    required String photoUrl,
  });
}

class StatusLocalDataSourceImpl implements StatusLocalDataSource {
  static const _uuid = Uuid();

  final List<StatusModel> _statuses = [
    StatusModel(
      uid: 'marx',
      username: 'Karl Marx',
      phoneNumber: '+49 30 1818-1883',
      photoUrl: ['https://picsum.photos/400/700?random=10'],
      profilePic: mockProfilePics['marx'] ?? '',
      statusId: _uuid.v4(),
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      whoCanSee: ['me'],
    ),
    StatusModel(
      uid: 'freire',
      username: 'Paulo Freire',
      phoneNumber: '+55 81 1921-1997',
      photoUrl: [
        'https://picsum.photos/400/700?random=20',
        'https://picsum.photos/400/700?random=21',
      ],
      profilePic: mockProfilePics['freire'] ?? '',
      statusId: _uuid.v4(),
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      whoCanSee: ['me'],
    ),
    StatusModel(
      uid: 'davis',
      username: 'Angela Davis',
      phoneNumber: '+1 205 1944-0000',
      photoUrl: ['https://picsum.photos/400/700?random=30'],
      profilePic: mockProfilePics['davis'] ?? '',
      statusId: _uuid.v4(),
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      whoCanSee: ['me'],
    ),
    StatusModel(
      uid: 'hooks',
      username: 'Bell Hooks',
      phoneNumber: '+1 502 1952-2021',
      photoUrl: [
        'https://picsum.photos/400/700?random=40',
        'https://picsum.photos/400/700?random=41',
        'https://picsum.photos/400/700?random=42',
      ],
      profilePic: mockProfilePics['hooks'] ?? '',
      statusId: _uuid.v4(),
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      whoCanSee: ['me'],
    ),
  ];

  @override
  Future<List<StatusModel>> getStatuses() async {
    final cutoff = DateTime.now().subtract(const Duration(hours: 24));
    return _statuses.where((s) => s.createdAt.isAfter(cutoff)).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> addStatus({
    required String username,
    required String photoUrl,
  }) async {
    final myIndex = _statuses.indexWhere((s) => s.uid == 'me');
    if (myIndex != -1) {
      final existing = _statuses[myIndex];
      _statuses[myIndex] = StatusModel(
        uid: existing.uid,
        username: existing.username,
        phoneNumber: existing.phoneNumber,
        photoUrl: [...existing.photoUrl, photoUrl],
        profilePic: existing.profilePic,
        statusId: existing.statusId,
        createdAt: DateTime.now(),
        whoCanSee: existing.whoCanSee,
      );
    } else {
      _statuses.add(StatusModel(
        uid: 'me',
        username: username,
        phoneNumber: '',
        photoUrl: [photoUrl],
        profilePic: '',
        statusId: _uuid.v4(),
        createdAt: DateTime.now(),
        whoCanSee: [],
      ));
    }
  }
}
