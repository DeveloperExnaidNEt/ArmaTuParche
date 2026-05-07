import 'package:armatuparceh/src/models/mercado_pago_credentials.dart';

class Environment {
 // static const String API_DELIVERY = "192.168.1.18:3000"; /* locall */
  // static const String API_DELIVERY = "129.212.149.95:3000";
  static const String API_DELIVERY = "129.212.149.95:3000";
  static const String API_KEY_MAPS = "AIzaSyDGpoI_HHcZg8iEhCg08Beg-ATQ6QvA7Ds";

  static MercadoPagoCredentials mercadoPagoCredentials = MercadoPagoCredentials(
      publicKey: 'TEST-5a5a60db-eceb-4de0-8c54-f6787bc1dd9d',
      accessToken: 'TEST-6865763280561961-091819-a1a70e670b628a4c98a4fa9bc897f522-829418553'
  );
}
