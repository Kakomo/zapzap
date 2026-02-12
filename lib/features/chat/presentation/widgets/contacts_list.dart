import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/widgets/loader.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/features/chat/presentation/notifiers/contacts_notifier.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_chat_screen.dart';

class ContactsList extends ConsumerWidget {
  const ContactsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactsAsync = ref.watch(contactsNotifierProvider);

    return contactsAsync.when(
      loading: () => const Loader(),
      error: (error, _) => Center(
        child: Text(
          error.toString(),
          style: const TextStyle(color: greyColor),
        ),
      ),
      data: (contacts) {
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
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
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
      },
    );
  }
}
