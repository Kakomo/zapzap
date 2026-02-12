import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:zapzap/contracts/login_contract.dart';
import 'package:zapzap/models/repositories/auth_repository.dart';

class LoginPresenter {
  final LoginViewContract _view;
  final AuthRepository _repo = AuthRepository(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );

  LoginPresenter(this._view);

  void signInWithPhone(BuildContext context, String phoneNumber) {
    if (phoneNumber.isEmpty) {
      _view.showError('Preencha todos os campos.');
      return;
    }
    _repo.signInWithPhone(context, phoneNumber);
  }
}
