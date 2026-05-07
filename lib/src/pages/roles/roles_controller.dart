import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

class RolesController {
  BuildContext? context;
  Function? refresh;

  User? user;
  SharedPref sharedPref = new SharedPref();

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    // OPTENER EL USUARIO DE SESION

    user = User.fromJson(await sharedPref.read('user'));
    refresh();
  }

  void goToPage(String route) {
    Navigator.pushNamedAndRemoveUntil(context!, route, (route) => false);
  }
}
