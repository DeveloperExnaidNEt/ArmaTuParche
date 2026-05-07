import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/address.dart';
import 'package:armatuparceh/src/models/mercado_pago_card_token.dart';
import 'package:armatuparceh/src/models/mercado_pago_document_type.dart';
import 'package:armatuparceh/src/models/mercado_pago_installment.dart';
import 'package:armatuparceh/src/models/mercado_pago_issuer.dart';
import 'package:armatuparceh/src/models/mercado_pago_payment.dart';
import 'package:armatuparceh/src/models/mercado_pago_payment_method_installments.dart';
import 'package:armatuparceh/src/models/order.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/mercado_pago_provider.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:http/http.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

class ClientPaymentsInstallmentsController {

  BuildContext? context;
  Function? refresh;

  MercadoPagoProvider _mercadoPagoProvider = new MercadoPagoProvider();
  User? user;
  SharedPref _sharedPref = new SharedPref();

  MercadoPagoCardToken? cardToken;
  List<Product> selectedProducts = [];

  double totalPayment = 0;

  MercadoPagoPaymentMethodInstallments? installments;
  List<MercadoPagoInstallment> installmentsList = [];
  MercadoPagoIssuer? issuer;
  MercadoPagoPayment? creditCardPayment;

  String? selectedInstallment;

  Address? address;

  ProgressDialog? progressDialog;

  String? identificationType;
  String? identificationNumber;

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;

    Map<String, dynamic> arguments = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    cardToken = MercadoPagoCardToken.fromJsonMap(arguments['card_token']);
    print('Card token argumetn de statements : ${cardToken!.toJson()}');
    identificationType = arguments['identification_type'];
    identificationNumber = arguments['identification_number'];


    progressDialog = ProgressDialog(context: context);

    selectedProducts = Product.fromJsonList(await _sharedPref.read('order')).toList!;

    user = User.fromJson(await _sharedPref.read('user'));

   // address = Address.fromJson(await _sharedPref.read('address'));

    _mercadoPagoProvider.init(context, user!);

    getTotalPayment();
    getInstallments();
  }

  void getInstallments() async {
    installments = await _mercadoPagoProvider.getInstallments(cardToken!.firstSixDigits!, totalPayment);
    print('OBJECT INSTALLMENTS: ${installments!.toJson()}');

    installmentsList = installments!.payerCosts!;
    issuer = installments!.issuer;

    refresh!();

  }

  void getTotalPayment() {
    selectedProducts.forEach((product) {
      totalPayment = totalPayment + (1 * product!.price!);
    });
    refresh!();
  }

  void createPay(String selectedTime, String selectedDate) async {
    if (selectedInstallment == null) {
      MySnackbar.show(context!, 'Debes seleccionar el número de cuotas');
      return;
    }

    Map<String, dynamic>? arguments =
    ModalRoute.of(context!)!.settings.arguments as Map<String, dynamic>?;

    if (arguments == null) {
      print('No se recibieron argumentos');
      return;
    }

    // Verificar si 'card_token' está presente en los argumentos
    if (arguments.containsKey('card_token')) {
      // Accede a los datos de 'card_token'
      dynamic? cardTokenData = arguments['card_token'];
      print('Datos del token de la tarjeta: $cardTokenData');

      // Intenta inicializar 'cardToken' a partir de los datos
      // Asegúrate de manejar los errores si los datos no están en el formato esperado
      MercadoPagoCardToken? cardToken;
      try {
        cardToken = MercadoPagoCardToken.fromJsonMap(cardTokenData);
        print('Card token inicializado: ${cardToken.toJson()}');
      } catch (e) {
        print('Error al inicializar cardToken: $e');
        return;
      }

      // Verifica si cardToken no es nulo antes de acceder a sus propiedades
      if (cardToken != null && cardToken.id != null) {
        Order order = new Order(

          products: selectedProducts,
          diareserva: selectedDate,
          horainicioreserva: selectedTime,
        );

        progressDialog!.show(max: 100, msg: 'Realizando transacción');

        Response? response = await _mercadoPagoProvider.createPayment(
          cardId: cardToken.id!,
          transactionAmount: totalPayment,
          installments: int.parse(selectedInstallment!),
          paymentMethodId: installments!.paymentMethodId!,
          paymentTypeId: installments!.paymentTypeId!,
          issuerId: installments!.issuer!.id!,
          emailCustomer: user!.email!,
          cardToken: cardToken.id!,
          identificationType: identificationType!,
          identificationNumber: identificationNumber!,
          order: order,
        );

        progressDialog!.close();

        if (response != null) {
          print('SE GENERÓ UN PAGO antes ${response.body}');

          final data = json.decode(response.body);

          if (response.statusCode == 201) {
            print('SE GENERO UN PAGO ${response.body}');


            Navigator.pushNamedAndRemoveUntil(context!, 'client/payments/contraentrega', (route) => false);
            print('CREDIT CART PAYMENT ${creditCardPayment!.toJson()}');
          } else if (response.statusCode == 501) {
            if (data['err']['status'] == 400) {
              badRequestProcess(data);
            } else {
              badTokenProcess(data['status'], installments!);
            }
          }
        }
      } else {
        // Manejar el caso cuando cardToken es nulo o su propiedad cardId es nula
        print('cardToken es nulo o cardId es nulo');
      }
    } else {
      print('No se encontró el token de la tarjeta en los argumentos');
    }
  }



  ///SI SE RECIBE UN STATUS 400
  void badRequestProcess(dynamic data){
    Map<String, String> paymentErrorCodeMap = {
      '3034' : 'Informacion de la tarjeta invalida',
      '205' : 'Ingresa el número de tu tarjeta',
      '208' : 'Digita un mes de expiración',
      '209' : 'Digita un año de expiración',
      '212' : 'Ingresa tu documento',
      '213' : 'Ingresa tu documento',
      '214' : 'Ingresa tu documento',
      '220' : 'Ingresa tu banco emisor',
      '221' : 'Ingresa el nombre y apellido',
      '224' : 'Ingresa el código de seguridad',
      'E301' : 'Hay algo mal en el número. Vuelve a ingresarlo.',
      'E302' : 'Revisa el código de seguridad',
      '316' : 'Ingresa un nombre válido',
      '322' : 'Revisa tu documento',
      '323' : 'Revisa tu documento',
      '324' : 'Revisa tu documento',
      '325' : 'Revisa la fecha',
      '326' : 'Revisa la fecha'
    };
    String? errorMessage;
    print('CODIGO ERROR ${data['err']['cause'][0]['code']}');

    if(paymentErrorCodeMap.containsKey('${data['err']['cause'][0]['code']}')){
      print('ENTRO IF');
      errorMessage = paymentErrorCodeMap['${data['err']['cause'][0]['code']}'];
    }else{
      errorMessage = 'No pudimos procesar tu pago';
    }
    MySnackbar.show(context!, errorMessage!);
    // Navigator.pop(context);
  }

  void badTokenProcess(String status, MercadoPagoPaymentMethodInstallments installments){
    Map<String, String> badTokenErrorCodeMap = {
      '106' : 'No puedes realizar pagos a usuarios de otros paises.',
      '109' : '${installments.paymentMethodId} no procesa pagos en ${selectedInstallment} cuotas',
      '126' : 'No pudimos procesar tu pago.',
      '129' : '${installments.paymentMethodId} no procesa pagos del monto seleccionado.',
      '145' : 'No pudimos procesar tu pago',
      '150' : 'No puedes realizar pagos',
      '151' : 'No puedes realizar pagos',
      '160' : 'No pudimos procesar tu pago',
      '204' : '${installments.paymentMethodId} no está disponible en este momento.',
      '801' : 'Realizaste un pago similar hace instantes. Intenta nuevamente en unos minutos',
    };
    String errorMessage;
    if(badTokenErrorCodeMap.containsKey(status.toString())){
      errorMessage =  badTokenErrorCodeMap[status]!;
    }else{
      errorMessage =  'No pudimos procesar tu pago';
    }
    MySnackbar.show(context!, errorMessage);
     Navigator.pop(context!);
  }


}