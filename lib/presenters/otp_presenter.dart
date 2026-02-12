import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:zapzap/contracts/otp_contract.dart';
import 'package:zapzap/models/repositories/auth_repository.dart';

class OtpPresenter {
  final OtpViewContract _view;
  final AuthRepository _repo = AuthRepository(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );

  OtpPresenter(this._view);

  void verifyOTP(BuildContext context, String verificationId, String userOTP) {
    _repo.verifyOTP(
      context: context,
      verificationId: verificationId,
      userOTP: userOTP,
    );
  }
}
