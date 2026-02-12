import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/common/utils/colors.dart';
import 'package:zapzap/features/group/controller/group_controller.dart';
import 'package:zapzap/features/group/widgets/select_contacts_group.dart';

class CreateGroupScreen extends ConsumerStatefulWidget {
  static const routeName = '/create-group';

  const CreateGroupScreen({super.key});

  @override
  ConsumerState<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends ConsumerState<CreateGroupScreen> {
  final _groupNameController = TextEditingController();

  @override
  void dispose() {
    _groupNameController.dispose();
    super.dispose();
  }

  void _createGroup() {
    final name = _groupNameController.text.trim();
    final members = ref.read(selectedGroupMembersProvider);

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite o nome do grupo')),
      );
      return;
    }

    if (members.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione pelo menos 1 membro')),
      );
      return;
    }

    ref.read(groupsProvider.notifier).createGroup(
          name: name,
          members: members,
        );

    // Limpar seleção
    ref.read(selectedGroupMembersProvider.notifier).state = [];

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final selectedCount = ref.watch(selectedGroupMembersProvider).length;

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
                'Membros: $selectedCount selecionado(s)',
                style: const TextStyle(
                  color: greyColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Expanded(child: SelectContactsGroup()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createGroup,
        child: const Icon(Icons.done, color: Colors.white),
      ),
    );
  }
}
