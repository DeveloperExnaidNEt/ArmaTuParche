import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:armatuparceh/src/models/Team.dart';
import 'package:armatuparceh/src/models/myteam.dart';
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
import '../models/join_team.dart';
import '../models/miembro.dart';

class TeamProvider {

  String _url = Environment.API_DELIVERY;
  String _api = '/api/team';
  BuildContext? context;
  User? sessionUser;

  get user => user;

  Future init(BuildContext context, User sessionUser) async {
    this.context = context;
    this.sessionUser = sessionUser;
  }
  Future<List<Team>> getTeams() async {
    Uri url = Uri.http(_url, '/api/team/getAll');

    final res = await http.get(url, headers: {
      'Authorization': user!.sessionToken!
    });

    final List data = json.decode(res.body);
    return data.map((e) => Team.fromJson(e)).toList();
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
      Uri url = Uri.http(_url, '$_api/getTeam');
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
      Uri url = Uri.http(_url, '$_api/create_comment_ar/${comment.postId}');

      final response = await http.post(
        url,
        headers: {
          'Authorization': sessionUser!.sessionToken!,
          'Content-Type': 'application/json'
        },
        body: jsonEncode({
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


  Future<List<Myteam>> getComments(String? postId) async {
    if (postId == null) {
      print('Error: postId es nulo');
      return [];
    }

    try {
      Uri url = Uri.http(_url, '$_api/getMyTeam/$postId');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser?.sessionToken ?? ''
      };

      final res = await http.get(url, headers: headers);

      if (res.statusCode == 200) {
        final List<dynamic> data = jsonDecode(res.body);
        print("Datos obtenidos del backend: $data"); // <-- Verifica los datos aquí
        return data.map((item) => Myteam.fromJson(item)).toList();
      } else {
        throw Exception('Error al obtener miembros del equipo');
      }

      final List<dynamic> data = json.decode(res.body);
      return data.map((commentJson) => Myteam.fromJson(commentJson)).toList();
    } catch (e) {
      print('Error obteniendo comentariossssss: $e');
      return [];
    }
  }

  Future<bool> joinTeam(int equipoId, int userId) async {
    Uri url = Uri.http(_url, '/api/team/join');

    final res = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'equipo_id': equipoId,
        'user_id': userId,
      }),
    );

    final data = json.decode(res.body);
    return data['success'] == true;
  }

  // ✅ FORMA CORRECTA:
  Future<List<TeamMember>> getMembers(int equipoId) async {
    try {
      // Asegúrate de que 'Environment.url' o tu variable de IP esté bien escrita
      // Si no tienes una variable global, usa el String directo para probar:
      String urlBase = "http://129.212.149.95:3000";

      final response = await http.get(
          Uri.parse('$urlBase/api/team/members/$equipoId'),
          headers: {
            'Content-type': 'application/json',
            // Si usas token, agrégalo aquí: 'Authorization': user.sessionToken!
          }
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        List<TeamMember> members = data.map((m) => TeamMember.fromJson(m)).toList();
        return members;
      } else {
        return [];
      }
    } catch (e) {
      print("Error en Provider getMembers: $e");
      return [];
    }
  }
  getTeam(param0) {}





}