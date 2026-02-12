import 'package:zapzap/features/auth/data/models/user_model.dart';

/// Interface para acesso remoto (Firebase Auth + Firestore).
/// Sera implementada quando Firebase for reativado.
abstract class AuthRemoteDataSource {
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

// TODO: Implementar AuthRemoteDataSourceImpl quando Firebase for reativado
// class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
//   final FirebaseAuth auth;
//   final FirebaseFirestore firestore;
//   ...
// }
