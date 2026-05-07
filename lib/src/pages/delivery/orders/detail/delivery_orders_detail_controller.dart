import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/order.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/orders_provider.dart';
//import 'package:flutter_delivery_udemy/src/provider/push_notifications_provider.dart';
import 'package:armatuparceh/src/provider/users_provider.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DeliveryOrdersDetailController {

  BuildContext? context;
  Function? refresh;

  Product? product;

  int counter = 1;
  double? productPrice;

  SharedPref _sharedPref = new SharedPref();

  double total = 0;
  Order? order;

  User? user;
  List<User> users = [];
  UsersProvider _usersProvider = new UsersProvider();
  OrdersProvider _ordersProvider = new OrdersProvider();
  //PushNotificationsProvider pushNotificationsProvider = new PushNotificationsProvider();
  String? idDelivery;

  Future init(BuildContext context, Function refresh, Order order) async {
    this.context = context;
    this.refresh = refresh;
    this.order = order;
    user = User.fromJson(await _sharedPref.read('user'));
    _usersProvider.init(context, sessionUser: user);
    _ordersProvider.init(context, user!);

    getTotal();
    getUsers();
    refresh();
  }

 /* void sendNotification(String tokenDelivery) {

    Map<String, dynamic> data = {
      'click_action': 'FLUTTER_NOTIFICATION_CLICK'
    };*/

   /* pushNotificationsProvider.sendMessage(
        tokenDelivery,
        data,
        'PEDIDO ASIGNADO',
        'te han asignado un pedido'
    );
  }*/

  void updateOrder() async {
    if(order!.status =='DESPACHADO'){
      ResponseApi? responseApi = await _ordersProvider.updateToOnTheWay(order!);
      MySnackbar.show(context!, responseApi!.message!);
      //sendNotification(deliveryUser.notificationToken);
      if(responseApi.success!){
      }
    }
    else{
    }

    }


  void getUsers() async {
    users = (await _usersProvider.getDeliveryMen())!;
    refresh!();
  }

  void getTotal() {
    total = 0;
    order!.products!.forEach((product) {
      total = total + (product.price! * product!.quantity!);
    });
    refresh!();
  }


}