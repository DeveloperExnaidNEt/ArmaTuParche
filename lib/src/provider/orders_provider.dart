import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:armatuparceh/src/api/environment.dart';
import 'package:armatuparceh/src/models/order.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

import '../models/category.dart';

class OrdersProvider {

  String _url = Environment.API_DELIVERY;
  String _api = '/api/orders';
  BuildContext? context;
  User? sessionUser;

  Future init(BuildContext context, User sessionUser) async {
    this.context = context;
    this.sessionUser = sessionUser;
  }

  List<int> getProductIdsFromData(List<dynamic> data) {
    List<int> productIds = [];

    // Iterar sobre cada elemento de data
    for (var item in data) {
      // Verificar si el elemento contiene la clave 'products'
      if (item.containsKey('products')) {
        // Obtener la lista de productos del elemento actual
        List<dynamic> products = item['products'];

        // Iterar sobre cada producto y obtener su ID
        for (var product in products) {
          // Verificar si el producto contiene la clave 'id'
          if (product.containsKey('id')) {
            // Obtener el ID del producto y convertirlo a entero
            int productId = int.tryParse(product['id'].toString()) ?? 0;

            // Agregar el ID del producto a la lista de IDs de productos
            productIds.add(productId);
          }
        }
      }
    }

    return productIds;
  }






  // Flutter Provider
  Future<List<int>> getByStatus(String status, String selectedDate, String selectedTime) async {
    try {
      // Ajustar la URL para incluir los parámetros en la ruta
      Uri url = Uri.http(_url, '$_api/findByStatus_ar/$status/$selectedDate/$selectedTime');



      final res = await http.get(
        url,
      );

      if (res.statusCode != 201) {
        print('Error en la respuesta del servidor: ${res.body}');
        throw Exception('Error al obtener los IDs de productos. Código de estado: ${res.statusCode}');
      }

      final List<dynamic> data = json.decode(res.body);
      List<int> productIds = List<int>.from(data.map((item) => item['productId']));

      return productIds;
    } catch (e) {
      print('Error al obtener los IDs de productos: $e');
      throw Exception('Error al obtener los IDs de productos. Detallestt: $e');
    }
  }


  Future<List<int>> getByStatusfavorite1( String status) async {
    try {
      // Ajusta la URL para incluir los parámetros de fecha, hora y estado
      SharedPref _sharedPref = new SharedPref();
      var user = User.fromJson(await _sharedPref.read('user'));
      var idUsuario= user.id;
      Uri url = Uri.http(_url, '$_api/findByStatusFavorite_ar/$status/$idUsuario');

      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': 'jwt ${user.sessionToken}'
      };

      final res = await http.get(url, headers: headers);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      print('Respuesta del servidor del provider vista en el controller favorite: ${res.body}');

      final List<dynamic> data = json.decode(res.body);
      print('después de la respuesta, esto trae la data: $data');

      // Obtener los IDs de los productos de la respuesta data
      List<int> productIds = getProductIdsFromData(data);
      print('IDs de productos: $productIds');

      // Retornar los IDs de los productos
      return productIds;
    } catch (e) {
      print('Error: $e');
      throw Exception('Error al obtener cIDs de productos. Detalles: $e');
    }
  }

  Future<List<Order>> getByStatusVendedor(String status) async {
    try {
      SharedPref _sharedPref = SharedPref();
      var user = User.fromJson(await _sharedPref.read('user'));
      var idUsuario = user.id;

      if (idUsuario == null) {
        throw Exception('ID de usuario no encontrado');
      }

      Uri url = Uri.http(_url, '$_api/findByStatusV_ar/$status/$idUsuario');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser?.sessionToken ?? '',
      };

      final res = await http.get(url, headers: headers);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');

      }

      final data = json.decode(res.body);

      if (data is List) {
        List<Order> orders = data.map((item) => Order.fromJson(item)).toList();
        return orders;
      } else {
        Order order = Order.fromJson(data);
        return [order];
      }
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  Future<List<int>> getByStatusFavorite(String selectedTime, String status, String selectedDate, User user) async {
    try {
      // Verifica que el `user` y `user.id` no sean nulos
      if (user == null || user.id == null) {
        throw Exception("Usuario no autenticado o ID de usuario no válido.");
      }

      // Ajusta la URL para incluir los parámetros de fecha, hora y estado
      var idUsuario = user.id;
      Uri url = Uri.http(_url, '$_api/findByStatusFavorite_ar/$status/$idUsuario');

      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': user.sessionToken ?? ''  // Utiliza el token del `user` autenticado
      };

      final res = await http.get(url, headers: headers);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        new SharedPref().logout(context!, user.id!);
        return [];
      }

      // Revisa si la respuesta del servidor es exitosa
      if (res.statusCode != 200) {
        print('Error en la respuesta del servidor: ${res.body}');
        throw Exception('Error en la respuesta del servidor. Código de estado: ${res.statusCode}');
      }

      // Imprime y procesa la respuesta en caso de éxito
      print('Respuesta del servidor del provider vista en el controller favorite: ${res.body}');
      final List<dynamic> data = json.decode(res.body);
      print('Después de la respuesta, esto trae la data: $data');

      // Obtener los IDs de los productos de la respuesta data
      List<int> productIds = getProductIdsFromData(data);
      print('IDs de productos: $productIds');

      // Retornar los IDs de los productos
      return productIds;
    } catch (e) {
      print('Error al obtener IDs de productos. Detalles: $e');
      throw Exception('Error al obtener IDs de productos. Detalles: $e');
    }
  }




  Future<List<Category>> getByStatusAndDate(
      String status,
      DateTime selectedDateTime,
      ) async {
    return []; // implementación real luego
  }



  Future<List<Order>> getByDeliveryAndStatus(String idDelivery, String status) async {
    return null!;
  }

  Future<List<Order>> getByClientAndStatus(String idClient, String status) async {
    try {
      // 1. Construir la URL (Asegúrate de que la ruta coincida con tu backend)
      Uri url = Uri.http(_url, '$_api/findByClientAndStatus_ar/$idClient/$status');

      // 2. Configurar Headers (Importante el Token)
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser?.sessionToken ?? ''
      };

      // 3. Hacer la petición GET
      final res = await http.get(url, headers: headers);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        // Lógica de logout si es necesario
        return [];
      }

      if (res.statusCode != 200 && res.statusCode != 201) { 
          print('Error en servidor: ${res.body}');
          return [];
        }
      // 4. Decodificar la respuesta
      final data = json.decode(res.body);
      print('JSON RECIBIDO: $data'); // 👈 Mira esto en la consola de Flutter

      if (data is List) {
        // Usamos el método estático de tu modelo Order para convertir la lista
        List<Order> orders = data.map((item) => Order.fromJson(item)).toList();
        return orders;
      } else {
        return [];
      }
    } catch (e) {
      print('Error en getByClientAndStatus: $e');
      return [];
    }
  }

  Future<ResponseApi?> create(Order order) async {
    try {
      Uri url = Uri.http(_url, '$_api/create_ar');
      SharedPref _sharedPref = SharedPref();
      var userData = await _sharedPref.read('user');

      if (userData == null) {
        return ResponseApi(success: false, message: 'Usuario no autenticado');
      }

      var user = User.fromJson(userData);
      var idUsuario = user.id; // Aquí tenemos el ID del usuario logueado

      // ACTUALIZA ESTE MAPA:
      Map<String, dynamic> cleanOrder = {
        'id_client': idUsuario, // 👈 ¡ESTA LÍNEA FALTABA!
        'products': order.products!.map((product) => {
          'id': product.id,
          'name': product.name,
          'description': product.description,
          'image1': product.image1,
          'image2': product.image2,
          'image3': product.image3,
          'price': product.price,
          'id_category': product.idCategory
        }).toList(),
        'diareserva': order.diareserva,
        'horainicioreserva': order.horainicioreserva,
        'status': 'RESERVADO' // Asegúrate de enviar un estado inicial
      };

      String bodyParams = json.encode(cleanOrder);
      print('Body a enviar (con id_client): $bodyParams'); // Verás que ya no es null

      Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Authorization': user.sessionToken ?? '',
      };

      final res = await http.post(url, headers: headers, body: bodyParams);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesión expirada');
        return ResponseApi(success: false, message: 'Sesión expirada');
      }

      if (res.statusCode == 201) {
        // Si el servidor responde con 201, asumimos que la creación fue exitosa
        print('Orden creada correctamente en el servidor');
        return ResponseApi(success: true, message: 'Orden creada correctamente');
      } else {
        // Si el código de estado no es 201 ni 401, mostramos el mensaje de error
        print('Error en la creación de la orden: ${res.statusCode} ${res.body}');
        Fluttertoast.showToast(msg: 'Error en la petición al servidor');
        return ResponseApi(success: false, message: 'Error en la creación de la orden');
      }
    } catch (e) {
      print('Error en provider: $e');
      return ResponseApi(success: false, message: 'Error en el servidor. Inténtelo más tarde');
    }
  }




  Future<ResponseApi?> contraentrega(Order order) async {
    try {
      Uri url = Uri.http(_url, '$_api/contraentrega_ar');
      String bodyParams = json.encode(order);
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
    }
    catch(e) {
      print('Error: $e');
      return null;
    }
  }


  Future<ResponseApi?> updateToDispatched(Order order) async {
    try {
      Uri url = Uri.http(_url, '$_api/updateToDispatched_ar');
      String bodyParams = json.encode(order);
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };
      final res = await http.put(url, headers: headers, body: bodyParams);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      final data = json.decode(res.body);
      ResponseApi responseApi = ResponseApi.fromJson(data);
      return responseApi;
    }
    catch(e) {
      print('Error: $e');
      return null;
    }
  }


  Future<ResponseApi?> updateToOnTheWay(Order order) async {
    try {
      Uri url = Uri.http(_url, '$_api/updateToOnTheWay_ar');
      String bodyParams = json.encode(order);
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };
      final res = await http.put(url, headers: headers, body: bodyParams);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      final data = json.decode(res.body);
      ResponseApi responseApi = ResponseApi.fromJson(data);
      return responseApi;
    }
    catch(e) {
      print('Error: $e');
      return null;
    }
  }


  Future<ResponseApi?> updateToDelivered(Order order) async {
    try {
      Uri url = Uri.http(_url, '$_api/updateToDelivered_ar');
      String bodyParams = json.encode(order);
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };
      final res = await http.put(url, headers: headers, body: bodyParams);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      final data = json.decode(res.body);
      ResponseApi responseApi = ResponseApi.fromJson(data);
      return responseApi;
    }
    catch(e) {
      print('Error: $e');
      return null;
    }
  }


  Future<ResponseApi?> updateLatLng(Order order) async {
    try {
      Uri url = Uri.http(_url, '$_api/updateLatLng_ar');
      String bodyParams = json.encode(order);
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };
      final res = await http.put(url, headers: headers, body: bodyParams);

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      final data = json.decode(res.body);
      ResponseApi responseApi = ResponseApi.fromJson(data);
      return responseApi;
    }
    catch(e) {
      print('Error: $e');
      return null;
    }
  }


  Future<List<Order>> _cargarCanchasReservadas(DateTime selectedDateTime) async {
    try {
      Uri url = Uri.http(_url, '$_api/getByDateTime_ar');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': sessionUser!.sessionToken!
      };

      final Map<String, dynamic> data = {
        'diareserva': selectedDateTime.day.toString(),
        'horainicioreserva': selectedDateTime.hour.toString(),
        'horafinreserva': selectedDateTime.hour.toString(),
      };

      final res = await http.post(url, headers: headers, body: json.encode(data));

      if (res.statusCode == 401) {
        Fluttertoast.showToast(msg: 'Sesion expirada');
        new SharedPref().logout(context!, sessionUser!.id!);
      }

      final jsonData = json.decode(res.body);
      List<Order> orders = Order.fromJsonList(jsonData) as List<Order>;
      return orders;
    } catch (e) {
      print('Error al cargar canchas reservadas: $e');
      return [];
    }
  }


}