import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/widgets/custom_button.dart';
import 'package:zapzap/features/auth/presentation/notifiers/auth_notifier.dart';
import 'package:zapzap/features/auth/presentation/screens/otp_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  static const routeName = '/login';

  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final phoneController = TextEditingController();
  Country? country;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void pickCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country c) {
        setState(() => country = c);
      },
    );
  }

  Future<void> sendPhoneNumber() async {
    if (country == null) {
      _showError('Escolha um pais primeiro.');
      return;
    }
    final phone = phoneController.text.trim();
    if (phone.isEmpty) {
      _showError('Preencha todos os campos.');
      return;
    }

    final phoneNumber = '+${country!.phoneCode}$phone';
    final notifier = ref.read(authNotifierProvider.notifier);
    final verificationId = await notifier.signInWithPhone(phoneNumber);

    if (verificationId != null && mounted) {
      Navigator.pushNamed(
        context,
        OTPScreen.routeName,
        arguments: verificationId,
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
      appBar: AppBar(
        title: const Text('Informe seu numero'),
        elevation: 0,
        backgroundColor: backgroundColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('O ZapZap vai precisar verificar seu numero.'),
            const SizedBox(height: 10),
            TextButton(
              onPressed: pickCountry,
              child: const Text('Escolha seu pais'),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                if (country != null) Text('+${country!.phoneCode}'),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: 'numero de telefone',
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: size.height * 0.35),
            SizedBox(
              width: 90,
              child: authState.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                      text: 'PROXIMO',
                      onPressed: sendPhoneNumber,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
