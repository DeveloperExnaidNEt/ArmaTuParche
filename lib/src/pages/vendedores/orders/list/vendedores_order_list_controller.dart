import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/pages/vendedores/orders/detail/restaurant_orders_detail_page.dart';
import 'package:armatuparceh/src/provider/orders_provider.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

import '../../../../models/order.dart';
import '../../../../models/user.dart';
import '../../../delivery/orders/detail/delivery_orders_detail_page.dart';


class VendedoresOrderListController {
  BuildContext? context;
  SharedPref _sharedPref = new SharedPref();
  GlobalKey<ScaffoldState> key = new GlobalKey<ScaffoldState>();

  Function? refresh;
  bool? isUpdate;
  User? user;

  List<String> status =['RESERVADO','EN USO','FINALIZADO'];
  OrdersProvider _ordersProvider = new OrdersProvider();

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    user = User.fromJson(await _sharedPref.read('user'));
    _ordersProvider.init(context, user!);
    refresh();
  }
  Future<List<Order>> getOrders(String statusName) async {
  // Aseguramos que siempre vaya en mayúsculas para que coincida con el Backend
  return await _ordersProvider.getByStatusVendedor(statusName.toUpperCase());
}

  void openBottomSheet(Order order) async {
  }

  void logout() {
    _sharedPref.logout(context!, user!.id!);
  }

  void openDrawer() {
    key.currentState!.openDrawer();
  }

  void gotoCategoryCreate() {
    Navigator.pushNamed(context!, 'sell/categories/create');
  }



  void gotoProductsCreate() {
    Navigator.pushNamed(context!, 'sell/products/create');
  }

  void gotoRoles() {
    Navigator.pushNamedAndRemoveUntil(context!, 'roles', (route) => false);
  }

  void gotoUpdate() {
    Navigator.pushNamedAndRemoveUntil(
        context!, 'client/update', (route) => false);
  }
}

