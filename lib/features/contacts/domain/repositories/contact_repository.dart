import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';
import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';

abstract class ContactRepository {
  Future<Either<Failure, List<ContactEntity>>> getContacts();
  Future<Either<Failure, List<ContactEntity>>> searchContacts(String query);
}
