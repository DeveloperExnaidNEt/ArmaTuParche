import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/pages/vendedores/orders/detail/restaurant_orders_detail_page.dart';
import 'package:armatuparceh/src/provider/orders_provider.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

import '../../../../models/order.dart';
import '../../../../models/user.dart';
import '../detail/client_orders_detail_page.dart';


class ClientOrderListController {
  BuildContext? context;
  SharedPref _sharedPref = new SharedPref();
  GlobalKey<ScaffoldState> key = new GlobalKey<ScaffoldState>();

  Function? refresh;
  bool? isUpdate;
  User? user;

  List<String> status =['RESERVADO', 'EN USO', 'FINALIZADO'];
  OrdersProvider _ordersProvider = new OrdersProvider();

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;

    final userData = await _sharedPref.read('user');
    if (userData != null) {
      user = User.fromJson(userData);
      // 🔥 IMPORTANTE: Inicializamos el provider con el usuario cargado
      _ordersProvider.init(context, user!);

      // Forzamos el redibujado para que el FutureBuilder se dispare con el ID del usuario
      refresh();
    }
  }
  Future<List<Order>> getOrders(String statusName) async {
    // Si el user aún no carga, retornamos lista vacía para evitar el error de id! nulo
    if (user?.id == null) return [];
    return await _ordersProvider.getByClientAndStatus(user!.id!, statusName);
  }
  void openBottomSheet(Order order) async {/*
    isUpdate = await showMaterialModalBottomSheet(
        context: context!,
        builder: (context)=> ClientOrdersDetailPage(order: order)
    );
    if (isUpdate!){
      refresh!();
    }*/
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
}
