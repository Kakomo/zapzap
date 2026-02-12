import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:zapzap/common/utils/colors.dart';

/// Avatar reutilizavel que mostra foto de perfil (URL) ou letra fallback.
class ProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final double radius;
  final Color backgroundColor;

  const ProfileAvatar({
    super.key,
    this.imageUrl,
    required this.name,
    this.radius = 30,
    this.backgroundColor = greyColor,
  });

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    if (url != null && url.isNotEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor,
        child: ClipOval(
          child: CachedNetworkImage(
            imageUrl: url,
            width: radius * 2,
            height: radius * 2,
            fit: BoxFit.cover,
            placeholder: (context, url) => _letterAvatar(),
            errorWidget: (context, url, error) => _letterAvatar(),
          ),
        ),
      );
    }
    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: _letterAvatar(),
    );
  }

  Widget _letterAvatar() {
    return Text(
      name.isNotEmpty ? name[0].toUpperCase() : '?',
      style: TextStyle(
        fontSize: radius * 0.7,
        color: Colors.white,
      ),
    );
  }
}
