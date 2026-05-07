import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:armatuparceh/src/models/category.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../models/address.dart';
import '../../../../models/order.dart';
import '../../../../models/response_api.dart';
import '../../../../models/user.dart';
import '../../../../provider/categories_provider.dart';
import '../../../../provider/orders_provider.dart';
import '../../../../provider/products_provider.dart';
import '../../../../provider/push_notification_provider.dart';
import '../../../../provider/users_provider.dart';

class ClientOrdersCreateController {

  BuildContext? context;
  SharedPref _sharedPref = SharedPref();
  GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
  Function? refresh;

  CategoriesProvider _categoriesProvider = CategoriesProvider();
  ProductsProvider _productsProvider = ProductsProvider();
  OrdersProvider _ordersProvider = new OrdersProvider();

  List<Product> selectedProducts = [];

  List<Category> categories = [];
  String? idCategory;
  List<int> excludedProductIds = [];
  TextEditingController _searchController = TextEditingController();

  PushNotificationsProvider pushNotificationsProvider = PushNotificationsProvider();


  List<String> tokens = [];

  String productName = '';
  DateTime selectedDateTime = DateTime.now(); // Nueva propiedad

  User? user;

  //reservas

  String selectedDate = ''; // Aquí almacenarás la fecha seleccionada
  String selectedTime = ''; // Aquí almacenarás la hora seleccionada
  String status = 'RESERVADO';

  Product? product;

  int counter = 1;
  double? productPrice;


  double total = 0;
  UsersProvider _usersProvider = new UsersProvider();


  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    selectedProducts = Product.fromJsonList(await _sharedPref.read('order')).toList!;





    user = User.fromJson(await _sharedPref.read('user'));
    _ordersProvider.init(context, user!);
    refresh();

    _categoriesProvider.init(context, user!);
    _productsProvider.init(context, user!);
    _ordersProvider.init(context, user!);
    this.idCategory = idCategory;

    getTotal();
    refresh();
  }

  void getTotal()async {
    List<Product>? selectedProducts =Product.fromJsonList(await _sharedPref.read('order')).toList;

    total = 0;
    selectedProducts!.forEach((product) {
      total = total + ( product.price!);
    });
    refresh!();
  }




  void removeItem(Product product) {
    if (product.quantity! > 1) {
      int index = selectedProducts.indexWhere((p) => p.id == product.id);
      selectedProducts[index].quantity = selectedProducts[index].quantity! - 1;
      _sharedPref.save('order', selectedProducts);
      getTotal();
    }
  }

  void deleteItem(Product product) {
    selectedProducts.removeWhere((p) => p.id == product.id);
    _sharedPref.save('order', selectedProducts);
    getTotal();
  }

  void goToAddress() {
    Navigator.pushNamed(context!, 'client/address/list');
  }




  void contraentrega(String? selectedDate, String? selectedTime, product) async {
    /*print('El usuario es : ${user?.id}, ${user?.name}, /* otras propiedades */');
    print('Fecha seleccionada en controller : $selectedDate');
    // Verificar si el valor almacenado es una cadena
    print('Productos +++++++++++++++++++++++++++++++++++seleccionados: ${selectedProducts}');
    // Suponiendo que Product tiene un constructor llamado fromJson
    Order order = Order(
      idClient: user!.id,
      idAddress: '1',
      products: selectedProducts,
      diareserva: selectedDate,
      horainicioreserva: selectedTime,
    );
    //ResponseApi? responseApi = await _ordersProvider.contraentrega(order);
      _usersProvider.init(context!, sessionUser: user);
      tokens = (await _usersProvider.getAdminsNotificationTokens())!;*/


      Navigator.pushNamed(context!, 'client/payments/create',arguments: {
      'selectedDate': selectedDate,
      'selectedTime': selectedTime,
      },);
     // print('Respuesta orden : ${responseApi?.message}');


  }

}