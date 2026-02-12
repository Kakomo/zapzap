import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/auth/domain/usecases/sign_in_with_phone.dart';
import 'package:zapzap/features/auth/domain/usecases/verify_otp.dart';
import 'package:zapzap/features/auth/domain/usecases/save_user_data.dart';
import 'package:zapzap/features/auth/presentation/providers/auth_providers.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

class AuthState {
  final bool isLoading;
  final String? error;
  final String? verificationId;

  const AuthState({
    this.isLoading = false,
    this.error,
    this.verificationId,
  });

  AuthState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
    String? verificationId,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      verificationId: verificationId ?? this.verificationId,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(
    signInWithPhone: ref.watch(signInWithPhoneUseCaseProvider),
    verifyOTP: ref.watch(verifyOTPUseCaseProvider),
    saveUserData: ref.watch(saveUserDataUseCaseProvider),
  ),
);

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

class AuthNotifier extends StateNotifier<AuthState> {
  final SignInWithPhone _signInWithPhone;
  final VerifyOTP _verifyOTP;
  final SaveUserData _saveUserData;

  AuthNotifier({
    required SignInWithPhone signInWithPhone,
    required VerifyOTP verifyOTP,
    required SaveUserData saveUserData,
  })  : _signInWithPhone = signInWithPhone,
        _verifyOTP = verifyOTP,
        _saveUserData = saveUserData,
        super(const AuthState());

  Future<String?> signInWithPhone(String phoneNumber) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _signInWithPhone(
      SignInWithPhoneParams(phoneNumber: phoneNumber),
    );

    return result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, error: failure.message);
        return null;
      },
      (verificationId) {
        state = state.copyWith(
          isLoading: false,
          verificationId: verificationId,
        );
        return verificationId;
      },
    );
  }

  Future<bool> verifyOTP({
    required String verificationId,
    required String userOTP,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _verifyOTP(
      VerifyOTPParams(
        verificationId: verificationId,
        userOTP: userOTP,
      ),
    );

    return result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, error: failure.message);
        return false;
      },
      (_) {
        state = state.copyWith(isLoading: false);
        return true;
      },
    );
  }

  Future<bool> saveUserData({
    required String name,
    String? profilePicPath,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _saveUserData(
      SaveUserDataParams(name: name, profilePicPath: profilePicPath),
    );

    return result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, error: failure.message);
        return false;
      },
      (_) {
        state = state.copyWith(isLoading: false);
        return true;
      },
    );
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}
