import 'package:chp_foundation/bloc/authentication/authentication_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  AuthenticationCubit(super.initialState);

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  checkAuthentication() {
    emit(AuthLoading());
    Future.delayed(const Duration(seconds: 2), () {
      _firebaseAuth.authStateChanges().listen((User? user) {
        if (user == null) {
          debugPrint('User is currently signed out!');
          emit(AuthFailure());
        } else {
          debugPrint('User is signed in!');
          emit(AuthSuccess(user.uid));
        }
      });
    });
  }

  logout() async {
    emit(AuthLoading());
    await _firebaseAuth.signOut();
    Future.delayed(const Duration(seconds: 1), () {
      emit(AuthLogout());
    });
  }
}
