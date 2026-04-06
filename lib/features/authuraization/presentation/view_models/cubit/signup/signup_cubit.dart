import 'dart:io';

import 'package:aleaf/features/home/presentation/view/home_view.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit() : super(SignupInitial());

  emailSignup({
    required String email,
    required String password,
    required String name,
    required int phone,
  }) async {
    emit(SignupLoading());
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      emit(SignupFailure(errMessage: 'Email format is invalid'));
      return;
    }

    final phoneString = phone.toString();
    if (phoneString.length == 11) {
      emit(SignupFailure(errMessage: 'Phone number format is invalid'));
      return;
    }
    try {
      final UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await FirebaseFirestore.instance
          .collection("users")
          .doc(credential.user!.uid)
          .set({
            "name": name,
            "phone": phone,
            "email": email,
            "uid": credential.user!.uid,
          });
      emit(SignupSucessed());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(SignupFailure(errMessage: 'The password provided is too weak.'));
      } else if (e.code == 'email-already-in-use') {
        emit(
          SignupFailure(
            errMessage: 'The account already exists for that email',
          ),
        );
      }
    } catch (e) {
      emit(SignupFailure(errMessage: "somthing was wrong"));
    }
  }

  Future<void> signInWithFacebook(BuildContext context) async {
    try {
      // تنظيف الجلسة السابقة فقط إذا كانت المنصة مدعومة
      if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
        await FacebookAuth.instance.logOut();
      }

      // تسجيل الدخول - شيل email permission
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['public_profile'], // شيل 'email' من هنا
      );

      if (result.status == LoginStatus.success) {
        final AccessToken accessToken = result.accessToken!;

        final OAuthCredential facebookAuthCredential =
            FacebookAuthProvider.credential(accessToken.tokenString);

        final UserCredential userCredential = await FirebaseAuth.instance
            .signInWithCredential(facebookAuthCredential);

        if (userCredential.user != null && context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeView()),
          );
        }
      } else if (result.status == LoginStatus.cancelled) {
        return;
      } else {
        emit(
          SignupFailure(
            errMessage: 'فشل تسجيل الدخول بـ Facebook: ${result.message}',
          ),
        );
      }
    } catch (e) {
      emit(SignupFailure(errMessage: 'حدث خطأ أثناء تسجيل الدخول بـ Facebook'));
    }
  }

  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize();

      await googleSignIn.signOut();

      final GoogleSignInAccount googleUser = await googleSignIn.authenticate(
        scopeHint: ['email'],
      );

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final authClient = googleSignIn.authorizationClient;
      final authorization = await authClient.authorizationForScopes(['email']);

      GoogleAuthProvider.credential(
        accessToken: authorization?.accessToken,
        idToken: googleAuth.idToken,
      );

      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeView()),
        );
      }
    } on GoogleSignInException catch (e) {
      String errorMessage;
      switch (e.code.name) {
        case 'canceled':
          return;
        case 'interrupted':
          errorMessage = 'تم مقاطعة تسجيل الدخول. حاول مرة أخرى';
          break;
        case 'clientConfigurationError':
          errorMessage = 'خطأ في إعدادات Google Sign-In';
          break;
        default:
          errorMessage = 'خطأ في تسجيل الدخول: ${e.description}';
      }

      emit(SignupFailure(errMessage: errorMessage));
    } catch (e) {
      emit(SignupFailure(errMessage: 'حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }
}
