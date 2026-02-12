import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/common/utils/colors.dart';
import 'package:zapzap/common/utils/mock_profile_pics.dart';
import 'package:zapzap/common/widgets/profile_avatar.dart';
import 'package:zapzap/features/select_contacts/controller/select_contact_controller.dart';

final selectedGroupMembersProvider = StateProvider<List<String>>((ref) => []);

class SelectContactsGroup extends ConsumerWidget {
  const SelectContactsGroup({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contacts = ref.watch(getContactsProvider);
    final selectedMembers = ref.watch(selectedGroupMembersProvider);

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        final isSelected = selectedMembers.contains(contact.id);

        return CheckboxListTile(
          value: isSelected,
          onChanged: (val) {
            final notifier = ref.read(selectedGroupMembersProvider.notifier);
            if (val == true) {
              notifier.state = [...selectedMembers, contact.id];
            } else {
              notifier.state =
                  selectedMembers.where((id) => id != contact.id).toList();
            }
          },
          title: Text(contact.name, style: const TextStyle(fontSize: 18)),
          subtitle: Text(contact.phoneNumber,
              style: const TextStyle(color: greyColor)),
          secondary: ProfileAvatar(
            imageUrl: mockProfilePics[contact.id],
            name: contact.name,
            radius: 20,
          ),
          activeColor: tabColor,
        );
      },
    );
  }
}
