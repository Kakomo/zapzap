import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/chat_controller.dart';
import 'package:zapzap/utils/colors.dart';
import 'package:zapzap/views/screens/mobile_chat_screen.dart';
import 'package:zapzap/views/widgets/profile_avatar.dart';

class ContactsList extends StatelessWidget {
  const ContactsList({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = context.watch<ChatController>().contacts;

    if (contacts.isEmpty) {
      return const Center(
        child: Text(
          'Nenhuma conversa ainda.',
          style: TextStyle(color: greyColor),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return Column(
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  MobileChatScreen.routeName,
                  arguments: {
                    'name': contact.name,
                    'uid': contact.contactId,
                  },
                );
              },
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
