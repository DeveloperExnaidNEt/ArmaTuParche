import 'dart:convert';

import 'package:armatuparceh/src/models/coment.dart';

Post postFromJson(String str) => Post.fromJson(json.decode(str));

String postToJson(Post data) => json.encode(data.toJson());

class Post {
  String? id;
  String? title;
  String? contenido;
  String? image1;
  String? idUser;
  String? userName;
  String? userImage;
  int? likes; // Número de likes
  List<Comment>? comments;

  List<Post>? toList = [];

  Post({
    this.id,
    this.title,
    this.contenido,
    this.image1,
    this.idUser,
    this.likes,
    this.comments,
    this.userName,
    this.userImage
  });

  factory Post.fromJson(Map<String, dynamic> json) => Post(
    id: json["id"] is int ? json["id"].toString() : json['id'],
    title: json["title"],
    contenido: json["contenido"],
    image1: json["image1"],
    idUser: json["id_user"],
    userName : json['user_name'],
    userImage : json['user_image'],
    likes: json["likes"] ?? 0, // Asegura un valor por defecto si no existe
    comments: json["comments"] != null
        ? (json["comments"] as List).map((c) => Comment.fromJson(c)).toList()
        : [], // Convierte correctamente los comentarios en objetos Comment
// Convierte los comentarios a lista
  );

  Post.fromJsonList(List<dynamic> jsonList) {
    if (jsonList == null) return;
    jsonList.forEach((item) {
      Post product = Post.fromJson(item);
      toList!.add(product);
    });
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "contenido": contenido,
    "image1": image1,
    "id_user": idUser,
    "likes": likes,
    "userName":userName,
    "userImage":userImage,
    "comments": comments,
  };

  static bool isInteger(num value) =>
      value is int || value == value.roundToDouble();
}
