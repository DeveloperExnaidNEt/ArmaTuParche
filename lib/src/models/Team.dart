import 'dart:convert';

import 'package:armatuparceh/src/models/coment.dart';



class Team {
  String? id;
  String? title;
  String? contenido;
  String? image1;
  String? createdAt;

  Team.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    title = json['title'];
    contenido = json['contenido'];
    image1 = json['image1'];
    createdAt = json['created_at'];
  }
}
