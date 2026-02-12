import 'package:fpdart/fpdart.dart';

abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Erro no servidor']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Erro no cache local']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Erro de autenticacao']);
}

/// Typedef para simplificar retornos de repositorios
typedef ResultFuture<T> = Future<Either<Failure, T>>;
typedef ResultVoid = Future<Either<Failure, void>>;
