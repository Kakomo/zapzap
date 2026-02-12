import 'package:flutter/material.dart';
import 'package:zapzap/contracts/otp_contract.dart';
import 'package:zapzap/presenters/otp_presenter.dart';
import 'package:zapzap/core/utils/colors.dart';

class OTPScreen extends StatefulWidget {
  static const routeName = '/otp';

  final String verificationId;

  const OTPScreen({super.key, required this.verificationId});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> implements OtpViewContract {
  late final OtpPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = OtpPresenter(this);
  }

  @override
  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _verifyOTP(String userOTP) {
    _presenter.verifyOTP(context, widget.verificationId, userOTP);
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
