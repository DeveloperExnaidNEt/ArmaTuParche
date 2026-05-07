import 'package:armatuparceh/src/models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CartModel {
  List<Product> _products = [];

  List<Product> get products => _products;

  void addProduct(Product product) {
    _products.add(product);
    _saveCartToPreferences();
  }

  Future<void> loadCartFromPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cartJson = prefs.getString('cart');
    if (cartJson != null) {
      List<dynamic> productList = json.decode(cartJson);
      _products = productList.map((product) => Product.fromJson(product)).toList();
    }
  }

  void _saveCartToPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> productList = _products.map((product) => product.toJson()).toList();
    prefs.setString('cart', json.encode(productList));
  }

  void clearCart() {
    _products.clear();
    _saveCartToPreferences();
  }
}
