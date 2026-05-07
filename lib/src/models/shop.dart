import 'dart:convert';

Shops ShopsFromJson(String str) => Shops.fromJson(json.decode(str));

String ShopsToJson(Shops data) => json.encode(data.toJson());

class Shops {
  Shops({
    this.id,
    this.name,
    this.description,
    this.created_for,
    this.route,
  });

  String? id;
  String? name;
  String? description;
  String? created_for;
  String? route;
  List<Shops> toList = [];

  factory Shops.fromJson(Map<String, dynamic> json) => Shops(
        id: json["id"] is int ? json["id"].toString() : json['id'],
        name: json["name"],
        description: json["description"],
        created_for: json["created_for"],
        route: json["route"],
      );

  Shops.fromJsonList(List<dynamic> jsonList) {
    if (jsonList == null) return;
    jsonList.forEach((item) {
      Shops shops = Shops.fromJson(item);
      toList.add(shops);
    });
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "created_for": created_for,
        "route": route,
      };
}
