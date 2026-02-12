import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/contacts/data/datasources/contact_local_data_source.dart';
import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';
import 'package:zapzap/features/contacts/domain/repositories/contact_repository.dart';

class ContactRepositoryImpl implements ContactRepository {
  final ContactLocalDataSource localDataSource;

  const ContactRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ContactEntity>>> getContacts() async {
    try {
      final contacts = localDataSource.getContacts();
      return Right(contacts);
    } catch (e) {
      return const Left(CacheFailure('Erro ao carregar contatos'));
    }
  }

  @override
  Future<Either<Failure, List<ContactEntity>>> searchContacts(String query) async {
    try {
      final contacts = localDataSource.searchContacts(query);
      return Right(contacts);
    } catch (e) {
      return const Left(CacheFailure('Erro ao pesquisar contatos'));
    }
  }
}
