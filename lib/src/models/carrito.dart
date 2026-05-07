import 'package:armatuparceh/src/models/product.dart';

class CartModel  {
  List<Product> products = [];

  // Agrega un producto al carrito
  void addProduct(Product product) {
    products.add(product);
  }

  // Elimina un producto del carrito
  void removeProduct(Product product) {
    products.remove(product);
  }

  // Calcula el total del carrito
  double get totalPrice {
    return products.fold(0, (sum, item) => sum + (double.tryParse(item.price! as String) ?? 0));
  }
}
