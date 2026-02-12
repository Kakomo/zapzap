import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/contacts/data/datasources/contact_local_data_source.dart';
import 'package:zapzap/features/contacts/data/repositories/contact_repository_impl.dart';
import 'package:zapzap/features/contacts/domain/repositories/contact_repository.dart';
import 'package:zapzap/features/contacts/domain/usecases/get_contacts.dart';
import 'package:zapzap/features/contacts/domain/usecases/search_contacts.dart';

final contactLocalDataSourceProvider = Provider<ContactLocalDataSource>(
  (ref) => ContactLocalDataSourceImpl(),
);

final contactRepositoryProvider = Provider<ContactRepository>(
  (ref) => ContactRepositoryImpl(
    localDataSource: ref.watch(contactLocalDataSourceProvider),
  ),
);

final getContactsUseCaseProvider = Provider<GetContacts>(
  (ref) => GetContacts(ref.watch(contactRepositoryProvider)),
);

final searchContactsUseCaseProvider = Provider<SearchContacts>(
  (ref) => SearchContacts(ref.watch(contactRepositoryProvider)),
);
