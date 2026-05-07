import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/models/servicios.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ClientServiciosDetailController {
  BuildContext? context;
  Function? refresh;

  Servicio? product;

  int counter = 1;
  double? productPrice;

  SharedPref _sharedPref = new SharedPref();

  List<Servicio> selectedProducts = [];

  Future init(BuildContext context, Function refresh, Servicio product) async {
    this.context = context;
    this.refresh = refresh;
    this.product = product;
    productPrice = product.price;

    // _sharedPref.remove('order');
    selectedProducts =
        Servicio.fromJsonList(await _sharedPref.read('order')).toList!;

    selectedProducts.forEach((p) {
      print('Producto seleccionado: ${p.toJson()}');
    });

    refresh();
  }

  void addToBag() {
    int index = selectedProducts.indexWhere((p) => p.id == product!.id);

    if (index == -1) {
      // PRODUCTOS SELECCIONADOS NO EXISTE ESE PRODUCTO
      if (product!.quantity == null) {
        product!.quantity = 1;
      }

      selectedProducts.add(product!);
    } else {
      selectedProducts[index].quantity = counter;
    }

    _sharedPref.save('order', selectedProducts);
    Fluttertoast.showToast(
        msg: 'Producto agregado',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  void addItem() {
    counter = counter + 1;
    productPrice = product!.price! * counter;
    product!.quantity = counter;
    refresh!();
  }

  void removeItem() {
    if (counter > 1) {
      counter = counter - 1;
      productPrice = product!.price! * counter;
      product!.quantity = counter;
      refresh!();
    }
  }

  void close() {
    Navigator.pop(context!);
  }
}
