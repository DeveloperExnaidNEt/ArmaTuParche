import 'dart:convert';
import 'package:armatuparceh/src/models/address.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/models/user.dart';

Order orderFromJson(String str) => Order.fromJson(json.decode(str));
String orderToJson(Order data) => json.encode(data.toJson());

class Order {
  String? id; // Cambiado a String para consistencia con otros modelos
  String? status;
  String? diareserva;
  String? horainicioreserva;
  String? idAddress;
  String? idDelivery;
  List<Product> products = []; // Inicializada para evitar null en iteraciones
  User? client;
  User? delivery;
  Address? address;

  Order({
    this.id,
    this.status,
    this.diareserva,
    this.horainicioreserva,
    this.idAddress,
    this.idDelivery,
    this.products = const [],
    this.client,
    this.delivery,
    this.address,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json["id"]?.toString(), // Más simple para asegurar String
    status: json["status"],
    diareserva: json["diareserva"],
    horainicioreserva: json["horainicioreserva"],
    idAddress: json["id_address"]?.toString(),
    idDelivery: json["id_delivery"]?.toString(),
    // Usamos el fromJsonList de Product si lo tienes, o este map:
    products: json["products"] != null
        ? List<Product>.from(json["products"].map((x) => x is String ? Product.fromJson(jsonDecode(x)) : Product.fromJson(x)))
        : [],
    client: json['client'] != null
        ? (json['client'] is String ? User.fromJson(jsonDecode(json['client'])) : User.fromJson(json['client']))
        : null,
    delivery: json['delivery'] != null
        ? (json['delivery'] is String ? User.fromJson(jsonDecode(json['delivery'])) : User.fromJson(json['delivery']))
        : null,
    address: json['address'] != null
        ? (json['address'] is String ? Address.fromJson(jsonDecode(json['address'])) : Address.fromJson(json['address']))
        : null,
  );

  static List<Order> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((order) => Order.fromJson(order)).toList();
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "status": status,
    "diareserva": diareserva,
    "horainicioreserva": horainicioreserva,
    "id_client": client?.id, // 👈 VITAL para evitar el error de id_client NULL
    "id_address": idAddress ?? address?.id,
    "id_delivery": idDelivery,
    "products": products.map((p) => p.toJson()).toList(),
  };
}