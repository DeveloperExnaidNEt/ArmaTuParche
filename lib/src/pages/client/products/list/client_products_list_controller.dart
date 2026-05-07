import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/category.dart';
import 'package:armatuparceh/src/provider/orders_provider.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

import '../../../../models/product.dart';
import '../../../../models/user.dart';
import '../../../../provider/categories_provider.dart';
import '../../../../provider/products_provider.dart';
import '../../../../provider/push_notification_provider.dart';
import '../../../../provider/users_provider.dart';
import '../detail/client_products_detail_page.dart';
import '../detail/list/product_list_favorite_screen.dart';

class ClientProductsListController {
  BuildContext? context;
  SharedPref _sharedPref = new SharedPref();
  GlobalKey<ScaffoldState> key = new GlobalKey<ScaffoldState>();
  Function? refresh;

  CategoriesProvider _categoriesProvider = new CategoriesProvider();
  OrdersProvider _ordersProvider = new OrdersProvider();
  ProductsProvider _productsProvider = new ProductsProvider();
  List<Category> categories = [];
  List<String> status =['LIBRE','RESERVADO', 'EN USO', 'CANCELADAS ', 'HISTORICO'];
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
    _categoriesProvider.init(context, user!);
    _productsProvider.init(context, user!);
    _ordersProvider.init(context, user!);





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


  Future<List<Product>> getProducts(String idCategory, String productName )async {
    if(productName.isEmpty){
      return await _productsProvider.getByCategory(idCategory);
    }
    else {
      return await _productsProvider.getByCategoryAndProductName(idCategory, productName);
    }

  }


  void getCategories() async {
    categories = (await _categoriesProvider.getAll()).cast<Category>();
    refresh!();
  }

  void openBottomSheet(Product product) {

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

  void gotoOrderCreatePage() {
    Navigator.pushNamed(context!, 'client/orders/create');
  }

  void goToOrdersList() {
    Navigator.pushNamed(context!, 'client/orders/list');
  }

  void goToMensajeria() {
    Navigator.pushNamed(context!, 'client/mensajeria/list');
  }

  void gotoUpdate() {
    Navigator.pushNamedAndRemoveUntil(
        context!, 'client/update', (route) => false);
  }


  //reservar citas


  // ... Otros métodos y propiedades

  void enviarDatosSeleccionados(DateTime selectedDateTime) {
  // Puedes realizar acciones con los datos seleccionados aquí
  print('Fecha y hora seleccionadas: $selectedDateTime');
  }

  void obtenerCanchasDisponibles(DateTime selectedDateTime) async {
    categories = (await _ordersProvider.getByStatusAndDate(status as String, selectedDateTime)).cast<Category>()!;
    refresh!();
  }


  void EnviarDatos(BuildContext context) async {
    try {
      // Suponiendo que _con.selectedDateTime contiene la fecha y hora seleccionadas
      String status = 'RESERVADO' ;

      // Llama a la función del provider de Orders pasando los parámetros necesarios
      List<int> productIds = await _ordersProvider.getByStatusfavorite1(status);
      // Verifica si hay órdenes antes de obtener los IDs de productos
      if (productIds.isNotEmpty) {
        // Llama a la función del provider de Products para obtener los productos por sus IDs
        List<Product> products = await _productsProvider.getProductsByIdFavorte(productIds);
        print('Productos recibidos:');
        for (Product product in products) {
          print('ID: ${product.id}, Nombre: ${product.name}, Precio: ${product.price}, categoría: ${product.idCategory}');
          // Puedes imprimir más campos según sea necesario

        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductListScreenFavorite(
              products: products,

            ),
          ),
        );
      }else{
        print('no viene productos del order provider');
      }
    } catch (e) {
      print('Errorito: $e');

      // Muestra un SnackBar en caso de error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Hubo un error al obtener las órdenes y productos por favoritos : $e'),
        ),
      );
    }
  }


}


