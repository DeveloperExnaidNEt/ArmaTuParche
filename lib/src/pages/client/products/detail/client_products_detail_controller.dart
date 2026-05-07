import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ClientProductsDetailController {

  SharedPref _sharedPref = new SharedPref();
  List<Product> selectedProducts = [];
  BuildContext? context;
  Function? refresh;
  Product? product;

  int counter = 1;
  double? productPrice;
  String? selectedDate;
  String? selectedTime;




  Future init(BuildContext context, Function refresh, Product product) async {
    this.context = context;
    this.refresh = refresh;
    this.product = product;
    productPrice = product.price;

    // _sharedPref.remove('order');
    var storedProducts = await _sharedPref.read('order');
    if (storedProducts != null) {
      selectedProducts = Product.fromJsonList(storedProducts).toList!;
    } else {
      selectedProducts = []; // Otra opción es inicializarlo como una lista vacía
    }

    /*selectedProducts.forEach((p) {
      print('Producto seleccionado: ${p.toJson()}');
    });*/

    refresh();
  }

  void addToBag(BuildContext context, String? selectedDate, String? selectedTime) {
    selectedProducts.add(product!);
    print('productos a agregar ${selectedProducts}');
    _sharedPref.save('order', selectedProducts);
    Fluttertoast.showToast(msg: 'Reserva Agregada');
    Navigator.pushNamed(
      context,
      'client/orders/create',
      arguments: {'selectedDate': selectedDate, 'selectedTime': selectedTime},
    );
  }


/* 
  Product? product;

  int counter = 1;
  double? productPrice;

  SharedPref _sharedPref = new SharedPref();

  List<Product> selectedProducts = [];



  Future init(BuildContext context, Function refresh, Product product) async {
    this.context = context;
    this.refresh = refresh;
    this.product = product;
    productPrice = product.price;

    // _sharedPref.remove('order');
    selectedProducts =
        Product.fromJsonList(await _sharedPref.read('order')).toList!;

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
  }*/
}
