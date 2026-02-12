import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';

/// Stub para quando Firebase for reativado.
abstract class ContactRemoteDataSource {
  Future<List<ContactEntity>> getContacts();
  Future<List<ContactEntity>> searchContacts(String query);
}
