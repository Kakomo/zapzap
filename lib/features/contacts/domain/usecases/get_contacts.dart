import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';
import 'package:zapzap/features/contacts/domain/repositories/contact_repository.dart';

class GetContacts {
  final ContactRepository repository;

  const GetContacts(this.repository);

  Future<Either<Failure, List<ContactEntity>>> call() {
    return repository.getContacts();
  }
}
