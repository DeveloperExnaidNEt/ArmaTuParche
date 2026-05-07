import 'dart:convert';

Product productFromJson(String str) => Product.fromJson(json.decode(str));

String productToJson(Product data) => json.encode(data.toJson());

class Product {

  String? id;
  String? name;
  String? description;
  String? direction;
  String? image1;
  String? image2;
  String? image3;
  double? price;
  int? idCategory;
  int? quantity;
  List<Product>? toList = [];
  String? id_user;
  String? category_name ;

  Product({
    this.id,
    this.name,
    this.description,
    this.image1,
    this.image2,
    this.image3,
    this.price,
    this.idCategory,
    this.quantity,
    this.id_user,
    this.category_name,
    this.direction,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"] is int ? json["id"].toString() : json['id'],
    name: json["name"],
    direction: json["direction"],
    description: json["description"],
    image1: json["image1"],
    image2: json["image2"],
    image3: json["image3"],
    price: json['price'] is String ? double.parse(json["price"]) : isInteger(json["price"]) ? json["price"].toDouble() : json['price'],
    idCategory: json["id_category"] is String ? int.parse(json["id_category"]) : json["id_category"],
    quantity: json["quantity"],
    id_user: json["id_user"],
    category_name: json["category_name"],
  );

  Product.fromJsonList(List<dynamic> jsonList) {
    if (jsonList == null) return;
    jsonList.forEach((item) {
      Product product = Product.fromJson(item);
      toList!.add(product);
    });
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "direction":direction,
    "description": description,
    "image1": image1,
    "image2": image2,
    "image3": image3,
    "price": price,
    "id_category": idCategory,
    "quantity": quantity,
    "id_user": id_user,
    "category_name":category_name
  };

  static bool isInteger(num value) => value is int || value == value.roundToDouble();

}
