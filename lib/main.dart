import 'package:armatuparceh/src/pages/social/socialwall/post_create_page.dart';
import 'package:armatuparceh/src/pages/social/socialwall/post_page.dart';
import 'package:armatuparceh/src/pages/social/team/createTeamPage.dart';
import 'package:armatuparceh/src/pages/social/team/teamPage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'package:armatuparceh/src/pages/client/orders/create/client_orders_create_page.dart';
import 'package:armatuparceh/src/pages/client/orders/list/client_orders_list_page.dart';
import 'package:armatuparceh/src/pages/client/orders/map/client_orders_map_page.dart';
import 'package:armatuparceh/src/pages/client/ordersservicios/create/client_ordersservicios_create_page.dart';
import 'package:armatuparceh/src/pages/client/payments/create/client_payments_create_page.dart';
import 'package:armatuparceh/src/pages/client/payments/installments/client_payments_installments_page.dart';
import 'package:armatuparceh/src/pages/client/payments/status/client_payments_contraentrega.dart';
import 'package:armatuparceh/src/pages/client/payments/status/client_payments_status_page.dart';
import 'package:armatuparceh/src/pages/client/products/detail/list/client_products_list_page.dart';
import 'package:armatuparceh/src/pages/client/products/detail/list/client_products_list_page2.dart';
import 'package:armatuparceh/src/pages/client/products/detail/list/product_list_favorite_screen.dart';
import 'package:armatuparceh/src/pages/client/products/list/calendar_disponible.dart';
import 'package:armatuparceh/src/pages/client/products/list/calendar_favorite.dart';
import 'package:armatuparceh/src/pages/client/products/list/client_products_list_page.dart';
import 'package:armatuparceh/src/pages/client/servicios/list/client_servicios_list_page.dart';
import 'package:armatuparceh/src/pages/client/update/client_update_page.dart';
import 'package:armatuparceh/src/pages/delivery/orders/list/delivery_orders_list_page.dart';
import 'package:armatuparceh/src/pages/login/login_page.dart';
import 'package:armatuparceh/src/pages/login/login_page_options.dart';
import 'package:armatuparceh/src/pages/login/login_page_google.dart';
import 'package:armatuparceh/src/pages/register/register_page.dart';
import 'package:armatuparceh/src/pages/roles/roles_page.dart';
import 'package:armatuparceh/src/pages/vendedores/categories/create/vendedores_categories_create_page.dart';
import 'package:armatuparceh/src/pages/vendedores/orders/list/vendedores_orders_list_page.dart';
import 'package:armatuparceh/src/pages/vendedores/products/create/vendedores_products_create_page.dart';
import 'package:armatuparceh/src/pages/vendedores/shops/create/vendedores_shops_create_page.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import 'package:armatuparceh/src/pages/client/payments/create/client_payments_create_page.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Handling a background message ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState(){
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Arma tu Parche',
      debugShowCheckedModeBanner: false,
      initialRoute: 'login',
      routes: {
        'login': (BuildContext context) => LoginPage(),
        'loginOption': (BuildContext context) => LoginPageOptions(),
        'loginGoogle': (BuildContext context) => LoginPageGoogle(),
        'register': (BuildContext context) => RegisterPage(),
        'roles': (BuildContext context) => RolesPage(),
        'client/products/list': (BuildContext context) =>
            ClientProductsListPage(),
        'client/products/favorite': (BuildContext context) =>
            ClientProductsLlistPagefavorite(),
        'client/calendar/favorite': (BuildContext context) =>
            DateTimeSelectionPageFavorite(),
        'client/calendar/disponible': (BuildContext context) =>
            DateTimeSelectionPagedisponible(),
        'client/mensajeria/list': (BuildContext context) =>
            ClientServiciosLlistPage(),
        'client/update': (BuildContext context) => ClienUpdatePage(),
        'client/orders/create': (BuildContext context) =>
            ClientOrdersCreatePage(),

        'client/orders/list': (BuildContext context) =>
            ClientOrdersListPage(),
        'client/ordersservicios/create': (BuildContext context) =>
            ClientOrdersServiciosCreatePage(),
        'client/payments/status': (BuildContext context) =>
            ClientPaymentsStatusPage(),
        'client/payments/contraentrega': (BuildContext context) =>
            ClientPaymentsContraentrega(),
        'client/payments/installments': (BuildContext context) =>
            ClientPaymentsInstallmentsPage(),
        'sell/orders/list': (BuildContext context) =>
            VendedoresOrdersListPage(),
        'sell/shops/create': (BuildContext context) =>
            VendedoresShopsCreatePage(),

        'sell/categories/create': (BuildContext context) =>
            VendedoresCategoriesCreatePage(),
        'sell/products/create': (BuildContext context) =>
            VendedoresProductsCreatePage(),
        'delivery/orders/list': (BuildContext context) =>
            DeliveryOrdersListPage(),
        'page/socialwall/list': (BuildContext context) => PostListPage(),
        'page/socialwall/create': (BuildContext context) => PostCreatePage(),
        'page/team': (BuildContext context) => TeamListPage(),
        'page/team/create': (BuildContext context) => TeamCreatePage(),
        'client/payments/create': (BuildContext context) => const ClientPaymentsCreatePage(),
        
      },
      theme: ThemeData(
          canvasColor: Colors.white,
          fontFamily: 'NimbusSans',
          primaryColor: MyColors.primaryColor),
    );
  }
}
