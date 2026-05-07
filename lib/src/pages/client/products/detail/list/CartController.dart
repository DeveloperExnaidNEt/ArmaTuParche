import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; // Para manejar JSON
import '../../../../../models/order.dart';
import '../../../../../models/product.dart';
import '../../../../../models/response_api.dart';
import '../../../../../models/user.dart';
import '../../../../../provider/orders_provider.dart';
import '../../../../../utils/shared_pref.dart';

class CartController {
  List<Product> selectedProducts = [];
  SharedPref _sharedPref = SharedPref();
  OrdersProvider _ordersProvider = new OrdersProvider();
  User? user;


  // Método para añadir un producto al carrito
  void addProduct(Product product) async {
    selectedProducts.add(product);
    await _saveOrder();
    print('Producto añadido: ${product.name}');
  }

  // Método para eliminar un producto del carrito
  void removeProduct(Product product) async {
    selectedProducts.removeWhere((p) => p.id == product.id);
    await _saveOrder();
    print('Producto eliminado: ${product.name}');
  }

  // Método para guardar la orden en SharedPreferences
  Future<void> _saveOrder() async {
    final prefs = await SharedPreferences.getInstance();
    // Convertir la lista de productos a JSON
    List<String> jsonList = selectedProducts.map((product) => productToJson(product)).toList();
    await prefs.setStringList('order', jsonList);
    print('Orden guardada: $jsonList');
  }

  // Método para cargar productos desde SharedPreferences
  Future<void> loadProducts() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList('order');

    if (jsonList != null) {
      selectedProducts = jsonList.map((jsonStr) => productFromJson(jsonStr)).toList();
      print('Productos cargados: ${selectedProducts.map((p) => p.name).toList()}');
    }
  }
  double calculateTotalPrice() {
    return selectedProducts.fold(0.0, (sum, product) => sum + (product.price ?? 0.0));
  }

  Future<ResponseApi?> createOrder() async {
    if (user != null) {
      DateTime selectedDateTime = DateTime.now();
      String selectedDate = DateFormat('yyyy-MM-dd').format(selectedDateTime);
      String selectedTime = DateFormat('HH:mm:ss').format(selectedDateTime);

      Order order = Order(

        products: selectedProducts,
        diareserva: selectedDate,
        horainicioreserva: selectedTime,
      );

      return await _ordersProvider.create(order);
    }
    return null;
  }

}
