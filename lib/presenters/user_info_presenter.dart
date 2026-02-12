import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:zapzap/contracts/user_info_contract.dart';
import 'package:zapzap/models/repositories/auth_repository.dart';

class UserInfoPresenter {
  final UserInfoViewContract _view;
  final AuthRepository _repo = AuthRepository(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );

  UserInfoPresenter(this._view);

  void saveUserData(BuildContext context, String name, File? profilePic) {
    if (name.isEmpty) {
      _view.showError('Digite seu nome.');
      return;
    }
    _repo.saveUserDataToFirebase(
      name: name,
      profilePic: profilePic,
      context: context,
    );
  }
}
