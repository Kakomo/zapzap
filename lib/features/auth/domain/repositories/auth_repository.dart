import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  /// Envia SMS de verificacao para o numero informado.
  /// Retorna o verificationId em caso de sucesso.
  Future<Either<Failure, String>> signInWithPhone(String phoneNumber);

  /// Verifica o codigo OTP recebido por SMS.
  Future<Either<Failure, void>> verifyOTP({
    required String verificationId,
    required String userOTP,
  });

  /// Salva os dados do usuario (nome e foto de perfil).
  Future<Either<Failure, void>> saveUserData({
    required String name,
    required String? profilePicPath,
  });

  /// Retorna o usuario atual (null se nao autenticado).
  Future<Either<Failure, UserEntity?>> getCurrentUser();

  /// Atualiza o estado online/offline do usuario.
  Future<Either<Failure, void>> setUserState(bool isOnline);
}
