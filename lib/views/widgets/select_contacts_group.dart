import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/contact_controller.dart';
import 'package:zapzap/utils/colors.dart';
import 'package:zapzap/utils/mock_profile_pics.dart';
import 'package:zapzap/views/widgets/profile_avatar.dart';

class SelectContactsGroup extends StatefulWidget {
  const SelectContactsGroup({super.key});

  /// Membros selecionados - acessivel pelo CreateGroupScreen.
  static List<String> selectedMembers = [];

  @override
  State<SelectContactsGroup> createState() => _SelectContactsGroupState();
}

class _SelectContactsGroupState extends State<SelectContactsGroup> {
  @override
  void initState() {
    super.initState();
    SelectContactsGroup.selectedMembers = [];
  }

  @override
  Widget build(BuildContext context) {
    final contacts = context.watch<ContactController>().contacts;

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        final isSelected =
            SelectContactsGroup.selectedMembers.contains(contact.id);

        return CheckboxListTile(
          value: isSelected,
          onChanged: (val) {
            setState(() {
              if (val == true) {
                SelectContactsGroup.selectedMembers.add(contact.id);
              } else {
                SelectContactsGroup.selectedMembers.remove(contact.id);
              }
            });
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
