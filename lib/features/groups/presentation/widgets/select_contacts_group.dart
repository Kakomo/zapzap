import 'package:flutter/material.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/models/repositories/contact_repository.dart';

class SelectContactsGroup extends StatefulWidget {
  const SelectContactsGroup({super.key});

  @override
  State<SelectContactsGroup> createState() => SelectContactsGroupState();
}

class SelectContactsGroupState extends State<SelectContactsGroup> {
  final SelectContactRepository _repo = SelectContactRepository();
  late final List<ContactInfo> _contacts;
  final List<String> _selectedIds = [];

  List<String> get selectedIds => List.unmodifiable(_selectedIds);

  @override
  void initState() {
    super.initState();
    _contacts = _repo.getContacts();
  }

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _contacts.length,
      itemBuilder: (context, index) {
        final contact = _contacts[index];
        final isSelected = _selectedIds.contains(contact.id);

        return CheckboxListTile(
          value: isSelected,
          onChanged: (_) => _toggleSelection(contact.id),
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
