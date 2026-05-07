import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/categoryenvios.dart';
import 'package:armatuparceh/src/models/servicios.dart';
import 'package:armatuparceh/src/provider/categoriesenvios_provider.dart';
import 'package:armatuparceh/src/provider/servicios_provider.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

import '../../../../models/user.dart';
import '../../../../provider/push_notification_provider.dart';
import '../detail/client_servicios_detail_page.dart';

class ClientServiciosListController {
  BuildContext? context;
  SharedPref _sharedPref = new SharedPref();
  GlobalKey<ScaffoldState> key = new GlobalKey<ScaffoldState>();
  Function? refresh;

  CategoriesEnviosProvider _categoriesEnviosProvider = new CategoriesEnviosProvider();
  ServiciosProvider _serviciosProvider= new ServiciosProvider();

  
  List<CategoryEnvios> categories = [];

  TextEditingController _searchController = new TextEditingController();

  PushNotificationsProvider pushNotificationsProvider = new PushNotificationsProvider();

  List <String> tokens = [];


  Timer? searchOnStoppedTyping;
  String productName = '';



  User? user;

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    user = User.fromJson(await _sharedPref.read('user'));
    refresh();
    _categoriesEnviosProvider.init(context, user!);
    _serviciosProvider.init(context, user!);



    getCategories();
  }
  void sendNotification(String tokenDelivery) {

    Map<String, dynamic> data = {
      'click_action': 'FLUTTER_NOTIFICATION_CLICK'
    };

    pushNotificationsProvider.sendMessage(
        tokenDelivery,
        data,
        'SERVICIO SOLICITADO',
        'Un clliente realizo un pedido de servicio en servibambi, click aca para mas detalles'
    );
  }




  void onChangedText(String text){
    Duration duration = Duration(milliseconds: 800);

    if(searchOnStoppedTyping != null){
      searchOnStoppedTyping!.cancel();
      refresh!();
    }

    searchOnStoppedTyping = new Timer(duration,() {
      productName = text;

      refresh!();
      print('TEXTO COMPLETO: $productName');
    });
  }


  Future<List<Servicio>> getProducts(String idCategory, String productName )async {
    if(productName.isEmpty){
      return await _serviciosProvider.getByCategory(idCategory);
    }
    else {
      return await _serviciosProvider.getByCategoryAndProductName(idCategory, productName);
    }

  }


  void getCategories() async {
    categories = (await _categoriesEnviosProvider.getAll()).cast<CategoryEnvios>();
    refresh!();
  }

  void openBottomSheet(Servicio product) {
  }

  void logout() {
    _sharedPref.logout(context!, user!.id!);
  }

  void openDrawer() {
    key.currentState!.openDrawer();
  }

  void gotoRoles() {
    Navigator.pushNamedAndRemoveUntil(context!, 'roles', (route) => false);
  }

  void gotoOrderServicioCreatePage() {
    Navigator.pushNamed(context!, 'client/ordersservicios/create');
  }

  void goToOrdersList() {
    Navigator.pushNamed(context!, 'client/orders/list');
  }

  void goToshop() {
    Navigator.pushNamed(context!, 'client/products/list');
  }

  void gotoUpdate() {
    Navigator.pushNamedAndRemoveUntil(
        context!, 'client/update', (route) => false);
  }
}
