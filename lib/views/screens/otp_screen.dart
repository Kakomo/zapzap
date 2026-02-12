import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/auth_controller.dart';
import 'package:zapzap/utils/colors.dart';

class OTPScreen extends StatelessWidget {
  static const routeName = '/otp';

  final String verificationId;

  const OTPScreen({super.key, required this.verificationId});

  void verifyOTP(BuildContext context, String userOTP) {
    context.read<AuthController>().verifyOTP(
          context,
          verificationId,
          userOTP,
        );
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
                    verifyOTP(context, val.trim());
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
