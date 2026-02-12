import 'package:flutter/material.dart';
import 'package:zapzap/contracts/create_group_contract.dart';
import 'package:zapzap/presenters/create_group_presenter.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/views/widgets/select_contacts_group.dart';

class CreateGroupScreen extends StatefulWidget {
  static const routeName = '/create-group';

  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen>
    implements CreateGroupViewContract {
  late final CreateGroupPresenter _presenter;
  final _groupNameController = TextEditingController();
  final _groupContactsKey = GlobalKey<SelectContactsGroupState>();

  @override
  void initState() {
    super.initState();
    _presenter = CreateGroupPresenter(this);
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    super.dispose();
  }

  @override
  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void closeScreen() {
    Navigator.pop(context);
  }

  void _createGroup() {
    final members = _groupContactsKey.currentState?.selectedIds ?? [];
    _presenter.createGroup(
      name: _groupNameController.text.trim(),
      members: members,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Criar Grupo'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: greyColor,
                  child: Icon(Icons.group, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _groupNameController,
                    decoration: const InputDecoration(
                      hintText: 'Nome do grupo',
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Membros: selecione abaixo',
                style: const TextStyle(
                  color: greyColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(child: SelectContactsGroup(key: _groupContactsKey)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createGroup,
        child: const Icon(Icons.done, color: Colors.white),
      ),
    );
  }
}
