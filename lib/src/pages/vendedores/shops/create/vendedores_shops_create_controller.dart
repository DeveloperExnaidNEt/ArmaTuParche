import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/shop.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/shops_provider.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VendedoresShopsCreateController {
  BuildContext? context;
  Function? refresh;
  TextEditingController nameController = new TextEditingController();
  TextEditingController descriptionController = new TextEditingController();
  ShopsProvider _shopsProvider = new ShopsProvider();
  User? user;
  SharedPref sharedPref = new SharedPref();

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    user = User.fromJson(await sharedPref.read('user'));
    _shopsProvider.init(context, user!);
  }

  void crearShops() async {
    String name = nameController.text;
    String description = descriptionController.text;
    String created_for = user!.id!;

    if (name.isEmpty || description.isEmpty) {
      MySnackbar.show(context!, ' Debe ingresar todos los campos');
      return;
    }

    Shops shop = new Shops(name: name, description: description, created_for: created_for);

    ResponseApi? responseApi = await _shopsProvider.create(shop);

    MySnackbar.show(context!, responseApi!.message!);
  }

  void buttonCancelar() {
    Navigator.pushNamedAndRemoveUntil(
        context!, 'sell/orders/list', (route) => false);
  }
}
