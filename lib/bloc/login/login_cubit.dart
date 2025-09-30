import 'package:chp_foundation/bloc/login/login_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(super.initialState);

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  generateOtp(String phone) async {
    emit(LoginLoading());
    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: '+91$phone',
        timeout: const Duration(minutes: 1),
        verificationCompleted: (PhoneAuthCredential credential) {
          signInWithCredential(credential).then((userCredential) {
            if (userCredential != null) {
              emit(LoginSuccess(userCredential.user!.uid));
            } else {
              emit(LoginFailure());
            }
          });
        },
        verificationFailed: (FirebaseAuthException e) {
          emit(OtpSentError());
        },
        codeSent: (String verificationId, int? resendToken) {
          emit(OtpSent(verificationId));
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } catch (e) {
      debugPrint("Error----------------- ${e.toString()}");
    }
  }

  signIn(String otp, String varificationId) {
    emit(VarifyingOtp());
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: varificationId, smsCode: otp);
    signInWithCredential(credential).then((userCredential) {
      if (userCredential != null) {
        emit(LoginSuccess(userCredential.user!.uid));
      } else {
        emit(LoginFailure());
      }
    });
  }

  Future<UserCredential?> signInWithCredential(PhoneAuthCredential credential) {
    return _firebaseAuth.signInWithCredential(credential).then((value) {
      return value;
    });
  }
}
