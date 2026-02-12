import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/common/utils/colors.dart';
import 'package:zapzap/common/utils/mock_profile_pics.dart';
import 'package:zapzap/common/widgets/profile_avatar.dart';
import 'package:zapzap/features/chat/screens/mobile_chat_screen.dart';
import 'package:zapzap/features/select_contacts/controller/select_contact_controller.dart';

class SelectContactsScreen extends ConsumerStatefulWidget {
  static const routeName = '/select-contact';

  const SelectContactsScreen({super.key});

  @override
  ConsumerState<SelectContactsScreen> createState() =>
      _SelectContactsScreenState();
}

class _SelectContactsScreenState extends ConsumerState<SelectContactsScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _selectContact(String name, String id) {
    Navigator.pushNamed(
      context,
      MobileChatScreen.routeName,
      arguments: {'name': name, 'uid': id},
    );
  }

  @override
  Widget build(BuildContext context) {
    final contacts = ref.watch(getContactsProvider);
    final filtered = _searchQuery.isEmpty
        ? contacts
        : contacts
            .where((c) =>
                c.name.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();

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
              onChanged: (val) => setState(() => _searchQuery = val),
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
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final contact = filtered[index];
                return InkWell(
                  onTap: () => _selectContact(contact.name, contact.id),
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
        ],
      ),
    );
  }
}
