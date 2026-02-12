import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';
import 'package:zapzap/features/contacts/domain/usecases/get_contacts.dart';
import 'package:zapzap/features/contacts/domain/usecases/search_contacts.dart';
import 'package:zapzap/features/contacts/presentation/providers/contact_providers.dart';

final selectContactsNotifierProvider =
    StateNotifierProvider<SelectContactsNotifier, AsyncValue<List<ContactEntity>>>(
  (ref) => SelectContactsNotifier(
    getContacts: ref.watch(getContactsUseCaseProvider),
    searchContacts: ref.watch(searchContactsUseCaseProvider),
  ),
);

class SelectContactsNotifier
    extends StateNotifier<AsyncValue<List<ContactEntity>>> {
  final GetContacts _getContacts;
  final SearchContacts _searchContacts;

  SelectContactsNotifier({
    required GetContacts getContacts,
    required SearchContacts searchContacts,
  })  : _getContacts = getContacts,
        _searchContacts = searchContacts,
        super(const AsyncValue.loading()) {
    loadContacts();
  }

  Future<void> loadContacts() async {
    state = const AsyncValue.loading();
    final result = await _getContacts();
    result.fold(
      (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
      (contacts) => state = AsyncValue.data(contacts),
    );
  }

  Future<void> search(String query) async {
    final result = await _searchContacts(query);
    result.fold(
      (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
      (contacts) => state = AsyncValue.data(contacts),
    );
  }
}
