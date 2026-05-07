import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/category.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/pages/client/products/detail/list/product_list_screen.dart';
import 'package:armatuparceh/src/provider/orders_provider.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';

import '../../../../../models/order.dart';
import '../../../../../models/product.dart';
import '../../../../../models/user.dart';
import '../../../../../provider/categories_provider.dart';
import '../../../../../provider/products_provider.dart';
import '../../../../../provider/push_notification_provider.dart';
import '../../../../../provider/users_provider.dart';
import '../detail/../client_products_detail_page.dart';

import 'package:intl/intl.dart'; // Importa el paquete intl para trabajar con fechas


class ClientProductsListController {
  BuildContext? context;
  SharedPref _sharedPref = SharedPref();
  GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
  Function? refresh;

  CategoriesProvider _categoriesProvider = CategoriesProvider();
  ProductsProvider _productsProvider = ProductsProvider();
  OrdersProvider _ordersProvider = new OrdersProvider();


  List<Category> categories = [];
  String? idCategory;
  List<int> excludedProductIds = [];
  TextEditingController _searchController = TextEditingController();

  PushNotificationsProvider pushNotificationsProvider = PushNotificationsProvider();


  List<String> tokens = [];

  Timer? searchOnStoppedTyping;
  String productName = '';
  DateTime selectedDateTime = DateTime.now(); // Nueva propiedad

  User? user;

  //reservas

  String selectedDate = ''; // Aquí almacenarás la fecha seleccionada
  String selectedTime = ''; // Aquí almacenarás la hora seleccionada
  String status = 'RESERVADO';


  get getAllProducts => null; // Estado fijo, puedes cambiar según necesites


  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    user = User.fromJson(await _sharedPref.read('user'));
    refresh();
    _categoriesProvider.init(context, user!);
    _productsProvider.init(context, user!);
    _ordersProvider.init(context, user!);
    this.idCategory = idCategory;


    getCategories();
  }

  Future<void> selectDateAndTime() async {
    DateTime pickedDate = (await showDatePicker(
      context: context!,
      initialDate: selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),

    ))!;

    if (pickedDate != null) {
      // Actualizar la fecha seleccionada sin incluir la hora
      selectedDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
      );
      print('el usuario es :${user}');
      refresh!();
    }
  }


  Future<List<Product>> getProducts(String idCategory,
      String productName) async {
    if (productName.isEmpty) {
      return await _productsProvider.getByCategory(idCategory);
    } else {
      return await _productsProvider.getByCategoryAndProductName(
          idCategory, productName);
    }
  }


  void getCategories() async {
    categories = (await _categoriesProvider.getAll()).cast<Category>();
    refresh!();
  }

  void goToCalendarFavorite(Product product) {
    Navigator.pushNamed(context!, 'client/calendar/favorite');
  }

  void logout() {
    _sharedPref.logout(context!, user!.id!);
  }

  void openDrawer() {
    if (key.currentState != null) {
      key.currentState!.openDrawer();
    } else {
      print('Error: key.currentState es nulo');
    }
  }


  void gotoRoles() {
    Navigator.pushNamedAndRemoveUntil(context!, 'roles', (route) => false);
  }

  void EnviarDatos2(BuildContext context) async {
    try {
      // Suponiendo que _con.selectedDateTime contiene la fecha y hora seleccionadas
      String selectedDate = DateFormat('yyyy-MM-dd').format(selectedDateTime);
      String selectedTime = DateFormat('HH:mm:ss').format(selectedDateTime);

      // Llama a la función del provider de Orders pasando los parámetros necesarios
      List<Object> orders = await _ordersProvider.getByStatus(
          status, selectedDate, selectedTime);

      if (orders.isEmpty) {
        // Si no hay órdenes, obtén todos los productos disponibles
        List<Product> allProducts = await _productsProvider.getAllProducts(
            selectedDate, selectedTime);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ProductListScreen(products: allProducts,
                  selectedDate: selectedDate,
                  selectedTime: selectedTime,),
          ),
        );
        return;
      } else {
        List<int> id_product = orders.map((order) =>
        int.tryParse(order.toString()) ?? 0).toList();

        print('IDs de productos: $id_product');

        // Llama a la función del provider de Products para obtener los productos por sus IDs
        List<Product> products = await _productsProvider.getProductsById(
            id_product, DateTime, DateTime);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ProductListScreen(products: products,
                  selectedDate: selectedDate,
                  selectedTime: selectedTime,),
          ),
        );
        print('Productos recibidos enviar datos 2:');
        for (Product product in products) {
          print('ID: ${product.id}, Nombre: ${product.name}, Precio: ${product
              .price}, categoria: ${product.idCategory}');
          // Puedes imprimir más campos según sea necesario
        }
      }


      // Obtiene los IDs de los productos asociados a las órdenes


      // Imprime los productos de una manera más legible


      // Resto de tu lógica para manejar las órdenes y productos obtenidos
      // Puedes utilizar las listas de órdenes (orders) y productos (products) según tu necesidad
    } catch (e) {
      print('ErrorO: $e');

      // Muestra un SnackBar en caso de error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Hubo un error al obtener las órdenes y productos: $e'),
        ),
      );
    }
  }


  void EnviarDatos(BuildContext context) async {
    try {
      // Suponiendo que _con.selectedDateTime contiene la fecha y hora seleccionadas
      String selectedDate = DateFormat('yyyy-MM-dd').format(selectedDateTime);
      String selectedTime = DateFormat('HH:mm:ss').format(selectedDateTime);
      String status = 'RESERVADO';

      // Llama a la función del provider de Orders pasando los parámetros necesarios
      List<int> productIds = await _ordersProvider.getByStatus(status, selectedDate, selectedTime);

      // Verifica si hay órdenes antes de obtener los IDs de productos
      if (productIds.isNotEmpty) {
        // Llama a la función del provider de Products para obtener los productos por sus IDs
        List<Product> products = await _productsProvider.getProductsById(productIds, selectedDate, selectedTime);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductListScreen(
              products: products,
              selectedDate: selectedDate,
              selectedTime: selectedTime,
            ),
          ),
        );

        // Imprime los productos de una manera más legible
        print('Productos recibidos:');
        for (Product product in products) {
          print('ID: ${product.id}, Nombre: ${product.name}, Precio: ${product.price}, categoría: ${product.idCategory}');
          // Puedes imprimir más campos según sea necesario
        }

        // Resto de tu lógica para manejar las órdenes y productos obtenidos
        // Puedes utilizar las listas de IDs de productos (productIds) y productos (products) según tu necesidad
      } else {
        // Si no hay órdenes, obtiene todos los productos
        List<Product> products = await _productsProvider.getAllProducts(selectedDate, selectedTime);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductListScreen(
              products: products,
              selectedDate: selectedDate,
              selectedTime: selectedTime,
            ),
          ),
        );
        print('Productos recibidos:');
        for (Product product in products) {
          print('ID: ${product.id}, Nombre: ${product.name}, Precio: ${product.price}, categoría: ${product.idCategory}');
          // Puedes imprimir más campos según sea necesario
        }
      }
    } catch (e) {
      print('Error: $e');

      // Muestra un SnackBar en caso de error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Hubo un error al obtener las órdenes y productos: $e'),
        ),
      );
    }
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

  // En tu controlador


  void openBottomSheet(BuildContext context, Product product, {String? selectedDate, String? selectedTime}) {
    if (context != null) {
      print('Vamos allá');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ClientProductsDetailPage(
            product: product,
            selectedDate: selectedDate,
            selectedTime: selectedTime,
          ),
        ),
      );
    } else {
      print('Error: context es nulo');
      // Manejar el caso cuando context es nulo
    }
  }


  // get canchas reservadas

  void createReserva() async {
    List<Product> selectedProducts = Product
        .fromJsonList(await _sharedPref.read('order'))
        .toList!;
    User? user = User.fromJson(await _sharedPref.read('user'));

    if (user != null) {
      print('El usuario es: ${user.id}, ${user.name}, /* otras propiedades */');

      String selectedDate = DateFormat('yyyy-MM-dd').format(selectedDateTime);
      String selectedTime = DateFormat('HH:mm:ss').format(selectedDateTime);
      String? userId = user.id;

      if (userId != null) {
        Order order = new Order(

          products: selectedProducts,
          diareserva: selectedDate,
          horainicioreserva: selectedTime,
        );

        print('Productos seleccionados: $selectedProducts');
        print('Detalles de la orden:');

        print('Productos: ${order.products}');
        print('Fecha de reserva: ${order.diareserva}');
        print('Hora de inicio de reserva: ${order.horainicioreserva}');

        ResponseApi? responseApi = await _ordersProvider.create(order);
        print('Respuesta serserva: ${responseApi!.message}');
      }
    }
  }


}