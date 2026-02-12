import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/core/widgets/loader.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_chat_screen.dart';
import 'package:zapzap/features/contacts/presentation/notifiers/contacts_notifier.dart';

class SelectContactsScreen extends ConsumerStatefulWidget {
  static const routeName = '/select-contact';

  const SelectContactsScreen({super.key});

  @override
  ConsumerState<SelectContactsScreen> createState() =>
      _SelectContactsScreenState();
}

class _SelectContactsScreenState extends ConsumerState<SelectContactsScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _navigateToChat(String name, String uid) {
    Navigator.pushNamed(
      context,
      MobileChatScreen.routeName,
      arguments: {'name': name, 'uid': uid},
    );
  }

  @override
  Widget build(BuildContext context) {
    final contactsAsync = ref.watch(selectContactsNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Selecionar contato'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: _searchController,
              onChanged: (val) =>
                  ref.read(selectContactsNotifierProvider.notifier).search(val),
              decoration: InputDecoration(
                hintText: 'Pesquisar contatos...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: searchBarColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: contactsAsync.when(
              loading: () => const Loader(),
              error: (error, _) => Center(
                child: Text(
                  error.toString(),
                  style: const TextStyle(color: greyColor),
                ),
              ),
              data: (contacts) => ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  return InkWell(
                    onTap: () => _navigateToChat(contact.name, contact.id),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(
                          contact.name,
                          style: const TextStyle(fontSize: 18),
                        ),
                        subtitle: Text(
                          contact.phoneNumber,
                          style: const TextStyle(color: greyColor),
                        ),
                        leading: ProfileAvatar(
                          imageUrl: mockProfilePics[contact.id],
                          name: contact.name,
                          radius: 25,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
