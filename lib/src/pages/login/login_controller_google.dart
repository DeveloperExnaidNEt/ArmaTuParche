import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/provider/users_provider2.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

import '../../models/user2.dart';
import '../../provider/push_notification_provider.dart';

class LoginControllerGoogle {
  BuildContext? context;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  UsersProvider2 usersProvider2 = UsersProvider2();
  SharedPref _sharedPref = SharedPref();
  PushNotificationsProvider pushNotificationsProvider =
  PushNotificationsProvider();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  late GoogleSignIn googleSignIn;


  Future<void> init(BuildContext context) async {
    this.context = context;
    await usersProvider2.init(context);

    User2 user = User2.fromJson(await _sharedPref.read('user') ?? {});

    if (user.sessionToken != null) {
      if (user.roles!.length > 1) {
        Navigator.pushNamedAndRemoveUntil(context, 'roles', (_) => false);
      } else {
        Navigator.pushNamedAndRemoveUntil(
          context,
          user.roles![0].route!,
              (_) => false,
        );
      }
    }
  }

  void goToRegisterPage() {
    Navigator.pushNamed(context!, 'register');
  }

  void goToLoginGoogle() {
    Navigator.pushNamed(context!, 'loginGoogle');
  }

  void goToLogin() {
    Navigator.pushNamed(context!, 'login');
  }

  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser =
      await googleSignIn.signIn();

      if (googleUser == null) {
        MySnackbar.show(context, 'Inicio de sesión cancelado');
        return;
      }

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      if (googleAuth.idToken == null) {
        throw Exception('No se pudo obtener el ID Token');
      }

      final AuthCredential credential =
      GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      final UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      final User? firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        MySnackbar.show(context, 'No se pudo autenticar el usuario');
        return;
      }

      String email = firebaseUser.email!;
      String? displayName = firebaseUser.displayName;
      String? photoURL = firebaseUser.photoURL;

      ResponseApi? deliveryUser =
      await usersProvider2.getByEmail(email);

      if (deliveryUser != null) {
        String password = 'usuariogoogle$email';

        ResponseApi? responseApi =
        await usersProvider2.login(email, password);

        if (responseApi!.success!) {
          User2 user = User2.fromJson(responseApi.data);
          _sharedPref.save('user', user.toJson());
          pushNotificationsProvider.saveTokenGoogle(user, context);
          _redirectUser(user);
        } else {
          MySnackbar.show(context, responseApi.message!);
        }
      } else {
        User2 user = User2(
          email: email,
          name: displayName,
          lastname: 'usuario google',
          phone: '',
          password: 'usuariogoogle$email',
          image: photoURL,
        );

        ResponseApi? responseApi =
        await usersProvider2.createWithImageGoogle(user);

        if (responseApi!.success!) {
          ResponseApi? loginResponse =
          await usersProvider2.login(email, user.password!);

          if (loginResponse!.success!) {
            User2 loggedUser =
            User2.fromJson(loginResponse.data);
            _sharedPref.save('user', loggedUser.toJson());
            pushNotificationsProvider.saveTokenGoogle(
                loggedUser, context);
            _redirectUser(loggedUser);
          }
        }
      }
    } catch (e) {
      print('Error Google Sign-In: $e');
      MySnackbar.show(
          context, 'Error al iniciar sesión con Google');
    }
  }


  void _redirectUser(User2 user) {
    if (user.roles!.length > 1) {
      Navigator.pushNamedAndRemoveUntil(
          context!, 'roles', (_) => false);
    } else {
      Navigator.pushNamedAndRemoveUntil(
          context!, user.roles![0].route!, (_) => false);
    }
  }
}
