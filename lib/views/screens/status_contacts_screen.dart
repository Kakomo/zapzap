import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/status_controller.dart';
import 'package:zapzap/utils/colors.dart';
import 'package:zapzap/views/widgets/profile_avatar.dart';
import 'package:zapzap/views/screens/status_screen.dart';

class StatusContactsScreen extends StatelessWidget {
  const StatusContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final statuses = context.watch<StatusController>().statuses;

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
