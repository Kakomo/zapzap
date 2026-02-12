import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:zapzap/contracts/login_contract.dart';
import 'package:zapzap/presenters/login_presenter.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    implements LoginViewContract {
  late final LoginPresenter _presenter;
  final phoneController = TextEditingController();
  Country? country;

  @override
  void initState() {
    super.initState();
    _presenter = LoginPresenter(this);
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void pickCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country c) {
        setState(() {
          country = c;
        });
      },
    );
  }

  void sendPhoneNumber() {
    if (country == null) {
      showError('Escolha um pais primeiro.');
      return;
    }
    final phoneNumber = '+${country!.phoneCode}${phoneController.text.trim()}';
    _presenter.signInWithPhone(context, phoneNumber);
  }

  @override
  Widget build(BuildContext context) {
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
                if (country != null)
                  Text('+${country!.phoneCode}'),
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
              child: CustomButton(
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
