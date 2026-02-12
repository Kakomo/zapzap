import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/features/auth/presentation/notifiers/auth_notifier.dart';
import 'package:zapzap/features/auth/presentation/screens/user_information_screen.dart';

class OTPScreen extends ConsumerStatefulWidget {
  static const routeName = '/otp';

  final String verificationId;

  const OTPScreen({super.key, required this.verificationId});

  @override
  ConsumerState<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends ConsumerState<OTPScreen> {
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _verifyOTP(String userOTP) async {
    final notifier = ref.read(authNotifierProvider.notifier);
    final success = await notifier.verifyOTP(
      verificationId: widget.verificationId,
      userOTP: userOTP,
    );

    if (success && mounted) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        UserInformationScreen.routeName,
        (route) => false,
      );
    } else {
      final error = ref.read(authNotifierProvider).error;
      if (error != null && mounted) _showError(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificando seu numero'),
        elevation: 0,
        backgroundColor: backgroundColor,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text('Enviamos um SMS com o codigo de verificacao.'),
            SizedBox(
              width: size.width * 0.5,
              child: TextField(
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  hintText: '- - - - - -',
                  hintStyle: TextStyle(fontSize: 30),
                ),
                keyboardType: TextInputType.number,
                onChanged: (val) {
                  if (val.length == 6) {
                    _verifyOTP(val.trim());
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
