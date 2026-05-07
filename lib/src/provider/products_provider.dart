import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:armatuparceh/src/api/environment.dart';
import 'package:armatuparceh/src/models/category.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

class ProductsProvider {

  String _url = Environment.API_DELIVERY;
  String _api = '/api/products';
  BuildContext? context;
  User? sessionUser;

  Future init(BuildContext context, User sessionUser) async {
    this.context = context;
    this.sessionUser = sessionUser;
  }


  Future<List<Product>> getByCategory(String idCategory) async {
    try {
      Uri url = Uri.http(_url, '$_api/findByCategory_ar/$idCategory');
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
      Product product = Product.fromJsonList(data);
      return product.toList!;
    }
    catch (e) {
      print('Error: $e');
      return [];
    }
  }

  Future<List<Product>> getByCategoryAndProductName(String idCategory,
      String productName) async {
    try {
      Uri url = Uri.http(
          _url, '$_api/findByCategoryAndProductName_ar/$idCategory/$productName');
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
      Product product = Product.fromJsonList(data);
      return product.toList!;
    }
    catch (e) {
      print('Error: $e');
      return [];
    }
  }

  Future<Stream?> create(Product product, List<File> images) async {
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

      request.fields['product'] = json.encode(product);
      final response = await request.send(); // ENVIARA LA PETICION
      return response.stream.transform(utf8.decoder);
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

//----------------------        Reservas     ----------------------------------
  Future<List<Product>> getAllProductsExcept(String idCategory,
      List<String> excludedIds) async {
    try {
      Uri url = Uri.http(_url, '$_api/allProductsExcept_ar');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };

      final res = await http.post(
        url,
        headers: headers,
        body: jsonEncode(
            {'idCategory': idCategory, 'excludedIds': excludedIds}),
      );

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      final data = json.decode(
          res.body); // Lista de productos excepto los IDs proporcionados
      Product product = Product.fromJsonList(data);
      return product.toList!;
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  Future<List<Product>> getProductsExcept(String idCategory, String productName,
      List<String> excludedIds) async {
    // Obtén todos los productos de la categoría y nombre dados
    List<Product> allProducts = await getByCategory(idCategory);

    // Filtra los productos para excluir aquellos con los IDs proporcionados
    List<Product> productsExcept = allProducts.where((product) =>
    !excludedIds.contains(product.id)).toList();

    // Si es necesario, puedes llamar a la función que obtiene los productos según el nombre
    // y fusionar ambas listas antes de devolver el resultado.

    return productsExcept;
  }

  Future<List<Product>> getProducts(String idCategory,
      String productName) async {
    if (productName.isEmpty) {
      return await getByCategory(idCategory);
    } else {
      return await getByCategoryAndProductName(idCategory, productName);
    }
  }

  Future<List<Product>> getProductsById(List<int> id_product,  selectedDate, selectedTime) async {
    try {
      // Ajusta la URL según tu API
      Uri url = Uri.http(_url, '$_api/getById_ar/${id_product.join(',')}');



      final res = await http.get(
        url,
      );

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      if (res.statusCode != 200) {
        print('Respuesta del servidor: ${res.body}');
        throw Exception('Error al obtener productos por IDs. Código de estado: ${res.statusCode}');
      }

      final List<dynamic> data = json.decode(res.body);
      List<Product> products = data.map((item) => Product.fromJson(item)).toList();
      return products;
    } catch (e) {
      print('Error: $e');
      throw Exception('Error al obtener productos por IDs de la funcion getbayid. Detalles: $e');
    }
  }


  // Agrega esta función al provider de productos
  Future<List<Product>> getProductsByIdFavorte(List<int> id_product) async {
    try {
      // Ajusta la URL según tu API
      Uri url = Uri.http(_url, '$_api/getByIdFavorite_ar/${id_product.join(',')}');

      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };

      final res = await http.get(
        url,
        headers: headers,
      );

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      if (res.statusCode != 200) {
        print('Respuesta del servidor: ${res.body}');
        throw Exception('Error al obtener productos por IDs. Código de estado: ${res.statusCode}');
      }

      final List<dynamic> data = json.decode(res.body);
      List<Product> products = data.map((item) => Product.fromJson(item)).toList();
      return products;
    } catch (e) {
      print('Error: $e');
      throw Exception('Error al obtener productos por IDs. Detalles: $e');
    }
  }





  Future<List<Product>> getAllProducts(String selectedDate, String selectedTime) async {
    try {
      // Ajusta la URL agregando selectedDate y selectedTime como query params
      Uri url = Uri.http(_url, '$_api/getAllProducts_ar', {
        'selectedDate': selectedDate,
        'selectedTime': selectedTime,
      });

      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!,
      };

      final res = await http.get(
        url,
        headers: headers,
      );

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      if (res.statusCode != 200) {
        print('Respuesta del servidor: ${res.body}');
        throw Exception('Error al obtener todos los productos. Código de estado: ${res.statusCode}');
      }

      final List<dynamic> data = json.decode(res.body);
      List<Product> products = data.map((item) => Product.fromJson(item)).toList();
      return products;
    } catch (e) {
      print('Error: $e');
      throw Exception('Error al obtener todos los productos. Detalles: $e');
    }
  }




}