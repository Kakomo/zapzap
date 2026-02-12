import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/features/groups/presentation/notifiers/groups_notifier.dart';
import 'package:zapzap/features/groups/presentation/widgets/select_contacts_group.dart';

class CreateGroupScreen extends ConsumerStatefulWidget {
  static const routeName = '/create-group';

  const CreateGroupScreen({super.key});

  @override
  ConsumerState<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends ConsumerState<CreateGroupScreen> {
  final _groupNameController = TextEditingController();
  final _groupContactsKey = GlobalKey<SelectContactsGroupState>();

  @override
  void dispose() {
    _groupNameController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _createGroup() async {
    final name = _groupNameController.text.trim();
    if (name.isEmpty) {
      _showError('Digite o nome do grupo');
      return;
    }

    final members = _groupContactsKey.currentState?.selectedIds ?? [];
    if (members.isEmpty) {
      _showError('Selecione pelo menos 1 membro');
      return;
    }

    final notifier = ref.read(groupsNotifierProvider.notifier);
    final success = await notifier.createGroup(
      name: name,
      selectedMembers: members,
    );

    if (success && mounted) {
      Navigator.pop(context);
    }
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
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Membros: selecione abaixo',
                style: TextStyle(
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
