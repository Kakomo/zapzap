import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/utils/utils.dart';
import 'package:zapzap/features/auth/presentation/notifiers/auth_notifier.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_layout_screen.dart';

class UserInformationScreen extends ConsumerStatefulWidget {
  static const routeName = '/user-information';

  const UserInformationScreen({super.key});

  @override
  ConsumerState<UserInformationScreen> createState() =>
      _UserInformationScreenState();
}

class _UserInformationScreenState
    extends ConsumerState<UserInformationScreen> {
  final nameController = TextEditingController();
  File? image;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void selectImage() async {
    image = await pickImageFromGallery(context);
    setState(() {});
  }

  Future<void> storeUserData() async {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      _showError('Digite seu nome.');
      return;
    }

    final notifier = ref.read(authNotifierProvider.notifier);
    final success = await notifier.saveUserData(
      name: name,
      profilePicPath: image?.path,
    );

    if (success && mounted) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        MobileLayoutScreen.routeName,
        (route) => false,
      );
    } else {
      final error = ref.read(authNotifierProvider).error;
      if (error != null && mounted) _showError(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Stack(
                children: [
                  image == null
                      ? const CircleAvatar(
                          backgroundImage: NetworkImage(
                            'https://png.pngitem.com/pimgs/s/649-6490124_katie-notopoulos-katienotopoulos-person-generic-placeholder-image-hd.png',
                          ),
                          radius: 64,
                        )
                      : CircleAvatar(
                          backgroundImage: FileImage(image!),
                          radius: 64,
                        ),
                  Positioned(
                    bottom: -10,
                    left: 80,
                    child: IconButton(
                      onPressed: selectImage,
                      icon: const Icon(Icons.add_a_photo),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    width: size.width * 0.85,
                    padding: const EdgeInsets.all(20),
                    child: TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        hintText: 'Digite seu nome',
                      ),
                    ),
                  ),
                  authState.isLoading
                      ? const CircularProgressIndicator()
                      : IconButton(
                          onPressed: storeUserData,
                          icon: const Icon(Icons.done),
                        ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
