import 'dart:convert';

CategoryEnvios categoryEnviosFromJson(String str) => CategoryEnvios.fromJson(json.decode(str));

String categoryEnviosToJson(CategoryEnvios data) => json.encode(data.toJson());

class CategoryEnvios {
  CategoryEnvios({
    this.id,
    this.name,
    this.description,
    this.route,
  });

  String? id;
  String? name;
  String? description;
  String? route;
  List<CategoryEnvios> toList = [];

  factory CategoryEnvios.fromJson(Map<String, dynamic> json) => CategoryEnvios(
        id: json["id"] is int ? json["id"].toString() : json['id'],
        name: json["name"],
        description: json["description"],
        route: json["route"],
      );

  CategoryEnvios.fromJsonList(List<dynamic> jsonList) {
    if (jsonList == null) return;
    jsonList.forEach((item) {
      CategoryEnvios categoryEnvios = CategoryEnvios.fromJson(item);
      toList.add(categoryEnvios);
    });
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "route": route,
      };
}
