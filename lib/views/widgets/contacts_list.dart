import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/contracts/contacts_list_contract.dart';
import 'package:zapzap/presenters/contacts_list_presenter.dart';
import 'package:zapzap/models/chat_contact.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/views/screens/mobile_chat_screen.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';

class ContactsList extends StatefulWidget {
  const ContactsList({super.key});

  @override
  State<ContactsList> createState() => _ContactsListState();
}

class _ContactsListState extends State<ContactsList>
    implements ContactsListViewContract {
  late final ContactsListPresenter _presenter;
  List<ChatContact> _contacts = [];

  @override
  void initState() {
    super.initState();
    _presenter = ContactsListPresenter(this);
    _presenter.loadContacts();
  }

  @override
  void showContacts(List<ChatContact> contacts) {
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
    if (_contacts.isEmpty) {
      return const Center(
        child: Text(
          'Nenhuma conversa ainda.',
          style: TextStyle(color: greyColor),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: _contacts.length,
      itemBuilder: (context, index) {
        final contact = _contacts[index];
        return Column(
          children: [
            InkWell(
              onTap: () => navigateToChat(contact.name, contact.contactId),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ListTile(
                  title: Text(
                    contact.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6.0),
                    child: Text(
                      contact.lastMessage,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  leading: ProfileAvatar(
                    imageUrl: contact.profilePic,
                    name: contact.name,
                    radius: 30,
                  ),
                  trailing: Text(
                    DateFormat.Hm().format(contact.timeSent),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: greyColor,
                        ),
                  ),
                ),
              ),
            ),
            const Divider(color: dividerColor, indent: 85),
          ],
        );
      },
    );
  }
}
