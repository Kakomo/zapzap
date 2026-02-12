import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:zapzap/common/utils/mock_profile_pics.dart';
import 'package:zapzap/models/status_model.dart';

const _uuid = Uuid();

class StatusRepository {
  final List<Status> _statuses = [
    Status(
      uid: 'marx',
      username: 'Karl Marx',
      phoneNumber: '+49 30 1818-1883',
      photoUrl: ['https://picsum.photos/400/700?random=10'],
      profilePic: mockProfilePics['marx'] ?? '',
      statusId: _uuid.v4(),
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      whoCanSee: ['me'],
    ),
    Status(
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
    Status(
      uid: 'davis',
      username: 'Angela Davis',
      phoneNumber: '+1 205 1944-0000',
      photoUrl: ['https://picsum.photos/400/700?random=30'],
      profilePic: mockProfilePics['davis'] ?? '',
      statusId: _uuid.v4(),
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      whoCanSee: ['me'],
    ),
    Status(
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

  List<Status> getStatuses() {
    final cutoff = DateTime.now().subtract(const Duration(hours: 24));
    return _statuses.where((s) => s.createdAt.isAfter(cutoff)).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  void addStatus({required String username, required String photoUrl}) {
    final myIndex = _statuses.indexWhere((s) => s.uid == 'me');
    if (myIndex != -1) {
      final existing = _statuses[myIndex];
      _statuses[myIndex] = Status(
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
      _statuses.add(Status(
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

final statusRepositoryProvider = Provider((ref) => StatusRepository());
