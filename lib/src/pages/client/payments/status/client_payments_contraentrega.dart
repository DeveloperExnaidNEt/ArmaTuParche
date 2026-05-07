import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:armatuparceh/src/models/mercado_pago_document_type.dart';
import 'package:armatuparceh/src/models/mercado_pago_installment.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/pages/client/payments/create/client_payments_create_controller.dart';
import 'package:armatuparceh/src/pages/client/payments/installments/client_payments_installments_controller.dart';
import 'package:armatuparceh/src/pages/client/payments/status/client_payments_status_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';

class ClientPaymentsContraentrega extends StatefulWidget {
  const ClientPaymentsContraentrega({Key? key}) : super(key: key);

  @override
  _ClientPaymentsContraentregaState createState() => _ClientPaymentsContraentregaState();
}

class _ClientPaymentsContraentregaState extends State<ClientPaymentsContraentrega> {

  ClientPaymentsStatusController _con = new ClientPaymentsStatusController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _clipPathOval(),
          _textCardDetail(),
          _textCardStatus()
        ],
      ),
      bottomNavigationBar: Container(
        height: 100,
        child: _buttonNext(),
      ),
    );
  }

  Widget _textCardDetail() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child:  Text(
        'Tu Reserva fue procesada exitosamente ',
        style: TextStyle(
            fontSize: 22
        ),
        textAlign: TextAlign.center,

      ),



    );
  }

  Widget _textCardStatus() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child:  Text(
        'La cancha se reservo el dia y hora seleccionada, recuerda estar presente con al menos 15 minutos para comenzar a tiempo, el reloj comienza a corren en punto de la hora seleccionada'
            ' !Buen JoGo¡',
        style: TextStyle(
            fontSize: 17
        ),
        textAlign: TextAlign.center,
      )

    );
  }

  Widget _clipPathOval() {
    return  ClipPath(
      clipper: OvalBottomBorderClipper(),
      child: Container(
        height: 250,
        width: double.infinity,
        color: MyColors.primaryColor,
        child: SafeArea(
          child: Column(
            children: [
              Image.asset(
                'assets/img/logo_login.png', // Reemplaza con la ruta correcta de tu imagen
                height: 150, // Altura de la imagen
                width: 150, // Ancho de la imagen
              ),
              Text(
                'Reserva Confirmada',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],

          ),
        ),
      ),
    );
  }

  Widget  _buttonNext(){
    return Container(
      margin: EdgeInsets.all(20),
      child: ElevatedButton(
        onPressed: _con.finishShopping,
        style: ElevatedButton.styleFrom(
            backgroundColor: MyColors.primaryColor,
            padding: EdgeInsets.symmetric(vertical: 5),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)
            )
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                height: 50,
                alignment: Alignment.center,
                child: Text(
                  'FINALIZAR RESERVA',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }


  void refresh() {
    setState(() {});
  }
}
