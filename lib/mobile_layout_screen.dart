import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/common/utils/colors.dart';
import 'package:zapzap/features/chat/widgets/contacts_list.dart';
import 'package:zapzap/features/group/screens/create_group_screen.dart';
import 'package:zapzap/features/group/widgets/groups_list.dart';
import 'package:zapzap/features/status/screens/status_contacts_screen.dart';
import 'package:zapzap/features/select_contacts/screens/select_contacts_screen.dart';
import 'package:zapzap/features/theme/screens/design_settings_screen.dart';

class MobileLayoutScreen extends ConsumerStatefulWidget {
  static const routeName = '/mobile-layout';

  const MobileLayoutScreen({super.key});

  @override
  ConsumerState<MobileLayoutScreen> createState() =>
      _MobileLayoutScreenState();
}

class _MobileLayoutScreenState extends ConsumerState<MobileLayoutScreen>
    with SingleTickerProviderStateMixin {
  // TODO: Adicionar WidgetsBindingObserver quando Firebase estiver habilitado
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void _onFabPressed() {
    switch (tabController.index) {
      case 0:
        Navigator.pushNamed(context, SelectContactsScreen.routeName);
        break;
      case 1:
        // TODO: Adicionar status (camera)
        break;
      case 2:
        Navigator.pushNamed(context, CreateGroupScreen.routeName);
        break;
    }
  }

  IconData get _fabIcon {
    switch (tabController.index) {
      case 0:
        return Icons.comment;
      case 1:
        return Icons.camera_alt;
      case 2:
        return Icons.group_add;
      default:
        return Icons.comment;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: const Text(
            'ZapZap',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: greyColor,
            ),
          ),
          centerTitle: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: greyColor),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.palette, color: greyColor),
              onPressed: () {
                Navigator.pushNamed(context, DesignSettingsScreen.routeName);
              },
            ),
            PopupMenuButton(
              icon: const Icon(Icons.more_vert, color: greyColor),
              onSelected: (value) {
                if (value == 'create-group') {
                  Navigator.pushNamed(context, CreateGroupScreen.routeName);
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'create-group',
                  child: Text('Criar Grupo'),
                ),
                PopupMenuItem(
                  value: 'settings',
                  child: Text('Configuracoes'),
                ),
              ],
            ),
          ],
          bottom: TabBar(
            controller: tabController,
            indicatorColor: tabColor,
            indicatorWeight: 4,
            labelColor: tabColor,
            unselectedLabelColor: greyColor,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            tabs: const [
              Tab(text: 'CONVERSAS'),
              Tab(text: 'STATUS'),
              Tab(text: 'GRUPOS'),
            ],
          ),
        ),
        body: TabBarView(
          controller: tabController,
          children: const [
            ContactsList(),
            StatusContactsScreen(),
            GroupsList(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _onFabPressed,
          child: Icon(_fabIcon, color: Colors.white),
        ),
      ),
    );
  }
}
