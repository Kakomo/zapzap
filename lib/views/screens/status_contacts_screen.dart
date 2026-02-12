import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/contracts/status_contacts_contract.dart';
import 'package:zapzap/presenters/status_contacts_presenter.dart';
import 'package:zapzap/models/status_model.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/views/screens/status_screen.dart';

class StatusContactsScreen extends StatefulWidget {
  const StatusContactsScreen({super.key});

  @override
  State<StatusContactsScreen> createState() => _StatusContactsScreenState();
}

class _StatusContactsScreenState extends State<StatusContactsScreen>
    implements StatusContactsViewContract {
  late final StatusContactsPresenter _presenter;
  List<Status> _statuses = [];

  @override
  void initState() {
    super.initState();
    _presenter = StatusContactsPresenter(this);
    _presenter.loadStatuses();
  }

  @override
  void showStatuses(List<Status> statuses) {
    setState(() => _statuses = statuses);
  }

  @override
  Widget build(BuildContext context) {
    if (_statuses.isEmpty) {
      return const Center(
        child: Text(
          'Nenhum status recente.',
          style: TextStyle(color: greyColor),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 10),
      itemCount: _statuses.length,
      itemBuilder: (context, index) {
        final status = _statuses[index];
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
