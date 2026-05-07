import 'dart:convert';

import 'package:armatuparceh/src/models/rol.dart';

User2 userFromJson(String str) => User2.fromJson(json.decode(str));

String userToJson(User2 data) => json.encode(data.toJson());

class User2 {
  String? id;
  String? name;
  String? lastname;
  String? email;
  String? phone;
  String? password;
  String? sessionToken;
  String? notificationToken;
  String? image;
  List<Rol>? roles = [];
  List<User2> toList = [];

  User2(
      {this.id,
      this.name,
      this.lastname,
      this.email,
      this.phone,
      this.password,
      this.sessionToken,
      this.notificationToken,
      this.image,
      this.roles});

  factory User2.fromJson(Map<String, dynamic> json) => User2(
        id: json["id"] is int ? json['id'].toString() : json["id"],
        name: json["name"],
        lastname: json["lastname"],
        email: json["email"],
        phone: json["phone"],
        password: json["password"],
        sessionToken: json["session_token"],
        notificationToken: json["notification_token"],
        image: json["image"],
        roles: json["roles"] == null
            ? []
            : List<Rol>.from(
                    json['roles'].map((model) => Rol.fromJson(model))) ??
                [],
      );
  User2.fromJsonList(List<dynamic> jsonList) {
    if (jsonList == null) return;
    jsonList.forEach((item) {
      User2 user = User2.fromJson(item);
      toList.add(user);
    });
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "lastname": lastname,
        "email": email,
        "phone": phone,
        "password": password,
        "session_token": sessionToken,
        "notification_token": notificationToken,
        "image": image,
        "roles": roles,
      };
}
