import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/select_contacts/repository/select_contact_repository.dart';

final getContactsProvider = Provider((ref) {
  final repo = ref.watch(selectContactRepositoryProvider);
  return repo.getContacts();
});
