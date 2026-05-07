import 'dart:convert';
import 'package:armatuparceh/src/models/order.dart';
import 'package:http/http.dart' as http;

class PaymentsProvider {
  // IP de tu Droplet de DigitalOcean
  String _url = '129.212.149.95:3000'; 
  String _api = '/api/payments';

  Future<String?> createPreference(Order order) async {
    try {
      Uri url = Uri.http(_url, '$_api/create');
      
      List<Map<String, dynamic>> items = order.products!.map((p) => {
        "title": p.name,
        "quantity": 1,
        "unit_price": p.price,
        "currency_id": "COP"
      }).toList();

      String body = jsonEncode({
        "orderId": order.id ?? "123", // ID de la reserva
        "items": items
      });

      final res = await http.post(
        url, 
        headers: {'Content-Type': 'application/json'}, 
        body: body
      );

      if (res.statusCode == 201) {
        return json.decode(res.body)['init_point'];
      }
      return null;
    } catch (e) {
      print('Error Provider Pagos: $e');
      return null;
    }
  }
}