import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';
import 'package:zapzap/features/contacts/presentation/providers/contact_providers.dart';

class SelectContactsGroup extends ConsumerStatefulWidget {
  const SelectContactsGroup({super.key});

  @override
  ConsumerState<SelectContactsGroup> createState() =>
      SelectContactsGroupState();
}

class SelectContactsGroupState extends ConsumerState<SelectContactsGroup> {
  List<ContactEntity> _contacts = [];
  final List<String> _selectedIds = [];

  List<String> get selectedIds => List.unmodifiable(_selectedIds);

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    final result = await ref.read(getContactsUseCaseProvider)();
    result.fold(
      (_) {},
      (contacts) => setState(() => _contacts = contacts),
    );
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
