import 'package:uuid/uuid.dart';
import 'package:zapzap/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<String> signInWithPhone(String phoneNumber);
  Future<void> verifyOTP({
    required String verificationId,
    required String userOTP,
  });
  Future<void> saveUserData({
    required String name,
    required String? profilePicPath,
  });
  Future<UserModel?> getCurrentUser();
  Future<void> setUserState(bool isOnline);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _uuid = Uuid();

  UserModel? _currentUser;
  String? _pendingVerificationId;

  @override
  Future<String> signInWithPhone(String phoneNumber) async {
    // Mock: gera um verificationId falso
    _pendingVerificationId = _uuid.v4();
    return _pendingVerificationId!;
  }

  @override
  Future<void> verifyOTP({
    required String verificationId,
    required String userOTP,
  }) async {
    // Mock: aceita qualquer OTP de 6 digitos
    if (userOTP.length != 6) {
      throw Exception('Codigo invalido');
    }
    // Autenticacao simulada — cria usuario basico
    _currentUser = UserModel(
      name: '',
      uid: _uuid.v4(),
      profilePic: '',
      isOnline: true,
      phoneNumber: '+5511999999999',
      groupId: [],
    );
  }

  @override
  Future<void> saveUserData({
    required String name,
    required String? profilePicPath,
  }) async {
    final uid = _currentUser?.uid ?? _uuid.v4();
    _currentUser = UserModel(
      name: name,
      uid: uid,
      profilePic: profilePicPath ??
          'https://png.pngitem.com/pimgs/s/649-6490124_katie-notopoulos-katienotopoulos-person-generic-placeholder-image-hd.png',
      isOnline: true,
      phoneNumber: _currentUser?.phoneNumber ?? '+5511999999999',
      groupId: _currentUser?.groupId ?? [],
    );
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<void> setUserState(bool isOnline) async {
    if (_currentUser != null) {
      _currentUser = UserModel(
        name: _currentUser!.name,
        uid: _currentUser!.uid,
        profilePic: _currentUser!.profilePic,
        isOnline: isOnline,
        phoneNumber: _currentUser!.phoneNumber,
        groupId: _currentUser!.groupId,
      );
    }
  }
}
