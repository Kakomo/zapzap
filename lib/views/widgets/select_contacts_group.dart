import 'package:flutter/material.dart';
import 'package:zapzap/contracts/select_contacts_group_contract.dart';
import 'package:zapzap/presenters/select_contacts_group_presenter.dart';
import 'package:zapzap/models/repositories/contact_repository.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';

class SelectContactsGroup extends StatefulWidget {
  const SelectContactsGroup({super.key});

  @override
  State<SelectContactsGroup> createState() => SelectContactsGroupState();
}

class SelectContactsGroupState extends State<SelectContactsGroup>
    implements SelectContactsGroupViewContract {
  late final SelectContactsGroupPresenter _presenter;
  List<ContactInfo> _contacts = [];
  List<String> _selectedIds = [];

  List<String> get selectedIds => _selectedIds;

  @override
  void initState() {
    super.initState();
    _presenter = SelectContactsGroupPresenter(this);
    _presenter.loadContacts();
  }

  @override
  void showContacts(List<ContactInfo> contacts) {
    setState(() => _contacts = contacts);
  }

  @override
  void updateSelection(List<String> selectedIds) {
    setState(() => _selectedIds = selectedIds);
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
          onChanged: (_) => _presenter.toggleSelection(contact.id),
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
