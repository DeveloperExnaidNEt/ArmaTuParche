import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/category.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/categories_provider.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VendedoresCategoriesCreateController {
  BuildContext? context;
  Function? refresh;
  TextEditingController nameController = new TextEditingController();
  TextEditingController descriptionController = new TextEditingController();

  CategoriesProvider _categoriesProvider = new CategoriesProvider();
  User? user;
  SharedPref sharedPref = new SharedPref();

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    user = User.fromJson(await sharedPref.read('user'));
    _categoriesProvider.init(context, user!);
  }

  void crearCategory() async {
    String name = nameController.text;
    String description = descriptionController.text;

    if (name.isEmpty || description.isEmpty) {
      MySnackbar.show(context!, ' Debe ingresar todos los campos');
      return;
    }

    Category category = new Category(name: name, description: description);

    ResponseApi? responseApi = await _categoriesProvider.create(category);

    MySnackbar.show(context!, responseApi!.message!);
  }

  void buttonCancelar() {
    Navigator.pushNamedAndRemoveUntil(
        context!, 'sell/orders/list', (route) => false);
  }
}
