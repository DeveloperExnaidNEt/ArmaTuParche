import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:armatuparceh/src/api/environment.dart';
import 'package:armatuparceh/src/models/shop.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

class ShopsProvider {
  String _url = Environment.API_DELIVERY;
  String _api = '/api/shops';
  BuildContext? context;
  User? sessionUser;

  Future init(BuildContext context, User sessionUser) async {
    this.context = context;
    this.sessionUser = sessionUser;
  }

  Future<List<Shops>> getAll() async {
    try {
      Uri url = Uri.http(_url, '$_api/getAll');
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
      Shops shop = Shops.fromJsonList(data);
      return shop.toList;
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  Future<ResponseApi?> create(Shops shop) async {
    try {
      Uri url = Uri.http(_url, '$_api/create');
      String bodyParams = json.encode(shop);
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };
      final res = await http.post(url, headers: headers, body: bodyParams);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      final data = json.decode(res.body);
      ResponseApi responseApi = ResponseApi.fromJson(data);
      return responseApi;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

}
