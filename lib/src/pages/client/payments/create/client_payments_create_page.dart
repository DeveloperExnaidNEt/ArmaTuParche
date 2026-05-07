import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'client_payments_create_controller.dart';

class ClientPaymentsCreatePage extends StatefulWidget {
  const ClientPaymentsCreatePage({Key? key}) : super(key: key);

  @override
  _ClientPaymentsCreatePageState createState() => _ClientPaymentsCreatePageState();
}

class _ClientPaymentsCreatePageState extends State<ClientPaymentsCreatePage> {
  ClientPaymentsCreateController _con = ClientPaymentsCreateController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((Duration timeStamp) {
      _con.init(context, refresh);
    });
  }

  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Finalizar Pago')),
      body: Column(
        children: [
          _resumenReserva(),
          Spacer(),
          _buttonPay(),
        ],
      ),
    );
  }

  Widget _resumenReserva() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Card(
        elevation: 3,
        child: ListTile(
          title: Text('Reserva de Cancha'),
          subtitle: Text('Fecha: ${_con.selectedDate}\nHora: ${_con.selectedTime}'),
          trailing: Text('\$${_con.totalPagar}', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buttonPay() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(30),
      child: ElevatedButton(
        onPressed: _con.processPayment,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          padding: EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
        ),
        child: Text('CONFIRMAR Y PAGAR', style: TextStyle(color: Colors.white, fontSize: 17)),
      ),
    );
  }
}