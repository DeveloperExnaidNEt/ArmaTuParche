import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/users_provider.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

import '../../provider/push_notification_provider.dart';

class LoginController {
  BuildContext? context;
  TextEditingController emailController = new TextEditingController();
  TextEditingController passwordController = new TextEditingController();

  UsersProvider usersProvider = new UsersProvider();
  SharedPref _sharedPref = new SharedPref();

  PushNotificationsProvider pushNotificationsProvider = new PushNotificationsProvider();


  Future init(BuildContext context) async {
    this.context = context;
    await usersProvider.init(context);

    User user = User.fromJson(await _sharedPref.read('user') ?? {});

    if (user?.sessionToken != null) {
      pushNotificationsProvider.saveToken(user, context);


      if (user.roles!.length > 1) {
        Navigator.pushNamedAndRemoveUntil(context, 'roles', (route) => false);
      } else {
        Navigator.pushNamedAndRemoveUntil(
            context, user!.roles![0].route!, (route) => false);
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

  void login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // Asegúrate de que el valor de responseApi pueda ser nulo y lo manejas
    ResponseApi? responseApi = await usersProvider.login(email, password);

    // Verifica si responseApi es null antes de acceder a sus propiedades
    if (responseApi == null) {
      print('La respuesta de la API es null');
      MySnackbar.show(context!, 'Error de conexión');
      return;
    }

    // Imprime el objeto para depurar
    print('Respuesta objeto: ${responseApi.toJson()}');

    // Verifica si success es null antes de usarlo
    if (responseApi.success != null && responseApi.success!) {
      User user = User.fromJson(responseApi.data);
      _sharedPref.save('user', user.toJson());
      pushNotificationsProvider.saveToken(user, context!);

      print('USUARIO LOGUEADO EN ESTRENALO: ${user.toJson()}');

      // Verifica si roles es null o si tiene elementos
      if (user.roles != null && user.roles!.length > 1) {
        Navigator.pushNamedAndRemoveUntil(context!, 'roles', (route) => false);
      } else if (user.roles != null && user.roles!.isNotEmpty) {
        Navigator.pushNamedAndRemoveUntil(
            context!, user.roles![0].route!, (route) => false);
      } else {
        print('El usuario no tiene roles definidos.');
      }
    } else {
      // Maneja el error si success es falso o null
      MySnackbar.show(context!, responseApi.message ?? 'Error desconocido');
    }
  }
}
