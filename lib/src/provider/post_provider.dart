import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:armatuparceh/src/api/environment.dart';
import 'package:armatuparceh/src/models/category.dart';
import 'package:armatuparceh/src/models/post.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../models/coment.dart';

class PostProvider {

  String _url = Environment.API_DELIVERY;
  String _api = '/api/post';
  BuildContext? context;
  User? sessionUser;

  Future init(BuildContext context, User sessionUser) async {
    this.context = context;
    this.sessionUser = sessionUser;
  }


  Future<List<Post>> getComentsPost(String idPost) async {
    try {
      Uri url = Uri.http(_url, '$_api/getComentPost/$idPost');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };
      final res = await http.get(url, headers: headers);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }
      final data = json.decode(res.body); // CATEGORIAS
      Post product = Post.fromJsonList(data);
      return product.toList!;
    }
    catch (e) {
      print('Error: $e');
      return [];
    }
  }



  Future<Stream?> createPost(Post post, List<File> images) async {
    try {
      Uri url = Uri.http(_url, '$_api/create_ar');
      final request = http.MultipartRequest('POST', url);
      request.headers['Authorization'] = sessionUser!.sessionToken!;

      for (int i = 0; i < images.length; i++) {
        request.files.add(http.MultipartFile(
          'image',
          http.ByteStream(images[i].openRead().cast()),
          await images[i].length(),
          filename: basename(images[i].path),
        ));
      }

      request.fields['post'] = json.encode(post);
      final response = await request.send(); // ENVIARA LA PETICION
      return response.stream.transform(utf8.decoder);
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }




  Future<List<Post>> getPosts() async{
    try {
      Uri url = Uri.http(_url, '$_api/getPosts');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };
      final res = await http.get(url, headers: headers);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }
      final data = json.decode(res.body); // CATEGORIAS
      Post product = Post.fromJsonList(data);
      return product.toList!;
    }
    catch (e) {
      print('Error: $e');
      return [];
    }
  }

  updatePost(Post post) {}

  deletePost(int id) {}

  likePost(int id) {}



  Future<bool> createComment(Comment comment) async {
    try {
      Uri url = Uri.http(_url, '/api/create_comment_ar/${comment.postId}');

      final response = await http.post(
        url,
        headers: {
          'Authorization': sessionUser!.sessionToken!,
          'Content-Type': 'application/json'
        },
        body: jsonEncode({
          'commenttext': comment.commentText,
          'id_user': comment.userId.toString() // Asegurar que se envíe como string
        }),
      );

      print(' Enviando a: $url');
      print(' Cuerpo de la petición: ${jsonEncode({
        'commenttext': comment.commentText,
        'id_user': comment.userId.toString()
      })}');

      if (response.statusCode == 201) {
        final Map<String, dynamic> decodedResponse = json.decode(response.body);
        return decodedResponse['success'] ?? false;
      } else {
        print('Error en la respuesta del servidor: ${response.body}');
        return false;
      }
    } catch (e) {
      print(' Error al enviar comentario: $e');
      return false;
    }
  }


  Future<List<Comment>> getComments(String? postId) async {
    if (postId == null) {
      print('Error: postId es nulo');
      return [];
    }

    try {
      Uri url = Uri.http(_url, '/api/getComments/$postId');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser?.sessionToken ?? ''
      };

      final res = await http.get(url, headers: headers);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
        return [];
      }

      final List<dynamic> data = json.decode(res.body);
      return data.map((commentJson) => Comment.fromJson(commentJson)).toList();
    } catch (e) {
      print('Error obteniendo comentarios: $e');
      return [];
    }
  }





}