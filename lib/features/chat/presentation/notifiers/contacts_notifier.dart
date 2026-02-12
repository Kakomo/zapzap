import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/usecases/usecase.dart';
import 'package:zapzap/features/chat/domain/entities/chat_contact_entity.dart';
import 'package:zapzap/features/chat/domain/usecases/get_contacts.dart';
import 'package:zapzap/features/chat/presentation/providers/chat_providers.dart';

final contactsNotifierProvider =
    StateNotifierProvider<ContactsNotifier, AsyncValue<List<ChatContactEntity>>>(
  (ref) => ContactsNotifier(ref.watch(getContactsUseCaseProvider)),
);

class ContactsNotifier
    extends StateNotifier<AsyncValue<List<ChatContactEntity>>> {
  final GetContacts _getContacts;

  ContactsNotifier(this._getContacts) : super(const AsyncValue.loading()) {
    loadContacts();
  }

  Future<void> loadContacts() async {
    state = const AsyncValue.loading();
    final result = await _getContacts(const NoParams());
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (contacts) => state = AsyncValue.data(contacts),
    );
  }
}
