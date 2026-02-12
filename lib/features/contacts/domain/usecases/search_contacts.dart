import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';
import 'package:zapzap/features/contacts/domain/repositories/contact_repository.dart';

class SearchContacts {
  final ContactRepository repository;

  const SearchContacts(this.repository);

  Future<Either<Failure, List<ContactEntity>>> call(String query) {
    return repository.searchContacts(query);
  }
}
