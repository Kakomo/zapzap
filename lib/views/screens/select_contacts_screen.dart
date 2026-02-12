import 'package:flutter/material.dart';
import 'package:zapzap/contracts/select_contacts_contract.dart';
import 'package:zapzap/presenters/select_contacts_presenter.dart';
import 'package:zapzap/models/repositories/contact_repository.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_chat_screen.dart';

class SelectContactsScreen extends StatefulWidget {
  static const routeName = '/select-contact';

  const SelectContactsScreen({super.key});

  @override
  State<SelectContactsScreen> createState() => _SelectContactsScreenState();
}

class _SelectContactsScreenState extends State<SelectContactsScreen>
    implements SelectContactsViewContract {
  late final SelectContactsPresenter _presenter;
  final _searchController = TextEditingController();
  List<ContactInfo> _contacts = [];

  @override
  void initState() {
    super.initState();
    _presenter = SelectContactsPresenter(this);
    _presenter.loadContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void showContacts(List<ContactInfo> contacts) {
    setState(() => _contacts = contacts);
  }

  @override
  void navigateToChat(String name, String uid) {
    Navigator.pushNamed(
      context,
      MobileChatScreen.routeName,
      arguments: {'name': name, 'uid': uid},
    );
  }

  @override
  Widget build(BuildContext context) {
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
              onChanged: (val) => _presenter.searchContacts(val),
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
              itemCount: _contacts.length,
              itemBuilder: (context, index) {
                final contact = _contacts[index];
                return InkWell(
                  onTap: () => navigateToChat(contact.name, contact.id),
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
