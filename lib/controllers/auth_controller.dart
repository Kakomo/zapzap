import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:zapzap/models/repositories/auth_repository.dart';
import 'package:zapzap/models/user_model.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );

  Future<UserModel?> getUserData() async {
    return await _authRepository.getCurrentUserData();
  }

  void signInWithPhone(BuildContext context, String phoneNumber) {
    _authRepository.signInWithPhone(context, phoneNumber);
  }

  void verifyOTP(BuildContext context, String verificationId, String userOTP) {
    _authRepository.verifyOTP(
      context: context,
      verificationId: verificationId,
      userOTP: userOTP,
    );
  }

  void saveUserDataToFirebase(BuildContext context, String name, File? profilePic) {
    _authRepository.saveUserDataToFirebase(
      name: name,
      profilePic: profilePic,
      context: context,
    );
  }

  Stream<UserModel> userDataById(String userId) {
    return _authRepository.userData(userId);
  }

  void setUserState(bool isOnline) {
    _authRepository.setUserState(isOnline);
  }
}
