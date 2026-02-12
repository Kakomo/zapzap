import 'package:flutter/material.dart';
import 'package:zapzap/utils/colors.dart';
import 'package:zapzap/utils/mock_profile_pics.dart';
import 'package:zapzap/views/widgets/profile_avatar.dart';
import 'package:zapzap/views/widgets/bottom_chat_field.dart';
import 'package:zapzap/views/widgets/chat_list.dart';

class MobileChatScreen extends StatelessWidget {
  static const routeName = '/mobile-chat';

  final String name;
  final String uid;

  const MobileChatScreen({
    super.key,
    required this.name,
    required this.uid,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ProfileAvatar(
              imageUrl: mockProfilePics[uid],
              name: name,
              radius: 18,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  'online',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: greyColor,
                      ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.video_call),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ChatList(contactId: uid),
          ),
          BottomChatField(
            contactId: uid,
            contactName: name,
          ),
        ],
      ),
    );
  }
}
