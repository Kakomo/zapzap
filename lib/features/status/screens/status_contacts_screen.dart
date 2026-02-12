import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/common/utils/colors.dart';
import 'package:zapzap/common/widgets/profile_avatar.dart';
import 'package:zapzap/features/status/controller/status_controller.dart';
import 'package:zapzap/features/status/screens/status_screen.dart';

class StatusContactsScreen extends ConsumerWidget {
  const StatusContactsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statuses = ref.watch(statusProvider);

    if (statuses.isEmpty) {
      return const Center(
        child: Text(
          'Nenhum status recente.',
          style: TextStyle(color: greyColor),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 10),
      itemCount: statuses.length,
      itemBuilder: (context, index) {
        final status = statuses[index];
        return ListTile(
          onTap: () {
            Navigator.pushNamed(
              context,
              StatusScreen.routeName,
              arguments: status,
            );
          },
          leading: CircleAvatar(
            backgroundColor: tabColor,
            radius: 27,
            child: ProfileAvatar(
              imageUrl: status.profilePic,
              name: status.username,
              radius: 24,
            ),
          ),
          title: Text(
            status.username,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          subtitle: Text(
            DateFormat('HH:mm').format(status.createdAt),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: greyColor,
                ),
          ),
        );
      },
    );
  }
}
