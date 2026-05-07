import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/servicios.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ClientOrdersServiciosCreateController {

  BuildContext? context;
  Function? refresh;

  Servicio? product;

  int counter = 1;
  double? productPrice;

  SharedPref _sharedPref = new SharedPref();

  List<Servicio> selectedProducts = [];
  double total = 0;

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;

    selectedProducts = Servicio.fromJsonList(await _sharedPref.read('order')).toList!;

    getTotal();
    refresh();
  }

  void getTotal() {
    total = 0;
    selectedProducts.forEach((product) {
      total = total + (product.quantity! * product.price!);
    });
    refresh!();
  }

  void addItem(Servicio product) {
    int index = selectedProducts.indexWhere((p) => p.id == product.id);
    selectedProducts[index].quantity = selectedProducts[index].quantity! + 1;
    _sharedPref.save('order', selectedProducts);
    getTotal();
  }

  void removeItem(Servicio product) {
    if (product.quantity! > 1) {
      int index = selectedProducts.indexWhere((p) => p.id == product.id);
      selectedProducts[index].quantity = selectedProducts[index].quantity! - 1;
      _sharedPref.save('order', selectedProducts);
      getTotal();
    }
  }

  void deleteItem(Servicio product) {
    selectedProducts.removeWhere((p) => p.id == product.id);
    _sharedPref.save('order', selectedProducts);
    getTotal();
  }

  void goToAddressservicios() {
    Navigator.pushNamed(context!, 'client/addressoneservicios/list');
  }

}