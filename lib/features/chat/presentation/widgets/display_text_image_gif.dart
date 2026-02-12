import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/features/chat/presentation/widgets/video_player_item.dart';

class DisplayTextImageGIF extends StatelessWidget {
  final String message;
  final MessageEnum type;

  const DisplayTextImageGIF({
    super.key,
    required this.message,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return switch (type) {
      MessageEnum.text => Text(
          message,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      MessageEnum.image => CachedNetworkImage(imageUrl: message),
      MessageEnum.video => VideoPlayerItem(videoUrl: message),
      MessageEnum.gif => CachedNetworkImage(imageUrl: message),
      MessageEnum.audio => const Icon(Icons.audiotrack, size: 30),
    };
  }
}
