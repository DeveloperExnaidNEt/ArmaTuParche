import 'package:armatuparceh/src/provider/payments_provider.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../models/order.dart';
import '../../../../models/product.dart';

class ClientPaymentsCreateController {
  BuildContext? context;
  Function? refresh;
  
  String? selectedDate;
  String? selectedTime;
  double totalPagar = 50000; // Ejemplo: Deberías traerlo del producto

  PaymentsProvider _paymentsProvider = PaymentsProvider();

  void init(BuildContext context, Function refresh) {
    this.context = context;
    this.refresh = refresh;

    // Recibimos los argumentos enviados por Navigator
    Map<String, dynamic> arguments = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    selectedDate = arguments['selectedDate'];
    selectedTime = arguments['selectedTime'];
    
    refresh();
  }

  void processPayment() async {
    // 1. Crear un objeto Order temporal para enviar al backend
    // Asegúrate de tener los datos del producto seleccionado aquí
    Order order = Order(
      diareserva: selectedDate,
      horainicioreserva: selectedTime,
      products: [Product(name: "Alquiler Cancha", price: totalPagar)] 
    );

    // 2. Mostrar Loading
    _showLoading();

    // 3. Obtener Link de Mercado Pago
    String? url = await _paymentsProvider.createPreference(order);
    
    Navigator.pop(context!); // Quitar Loading

    if (url != null) {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      }
    } else {
      _showSnackBar('Error al generar el pago');
    }
  }

  void _showLoading() {
    showDialog(context: context!, builder: (c) => Center(child: CircularProgressIndicator()));
  }

  void _showSnackBar(String text) {
    ScaffoldMessenger.of(context!).showSnackBar(SnackBar(content: Text(text)));
  }
}