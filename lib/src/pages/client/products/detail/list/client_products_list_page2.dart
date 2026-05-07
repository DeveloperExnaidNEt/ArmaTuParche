import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';

import 'client_products_list_controllerfavorite.dart';

class ClientProductsLlistPagefavorite extends StatefulWidget {
  const ClientProductsLlistPagefavorite({Key? key}) : super(key: key);

  @override
  State<ClientProductsLlistPagefavorite> createState() => _ClientProductsLlistPagefavoriteState();
}

class _ClientProductsLlistPagefavoriteState extends State<ClientProductsLlistPagefavorite> {
  ClientProductsListControllerFavorite _con = ClientProductsListControllerFavorite();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance!.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh);
    });
  }

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _con.key,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(160),
        child: AppBar(
          title: Text('Selecciona Fecha y Hora'),
          automaticallyImplyLeading: false,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  MyColors.primaryOpacityColor,
                  MyColors.primaryColorDark,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

        ),


      ),
        drawer: _drawer(),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/img/fondoproducto.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _dateTimeSelection(),
              SizedBox(height: 15),
            ],
          ),
        ),
    );
  }




  Widget _dateTimeSelection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Buscar Disponibilidad Canchas Favoritas',
            style: TextStyle(fontSize:32, fontWeight: FontWeight.bold,),
          ),
          SizedBox(height: 30),
          Text(
            'Por favor proceda a ingresar el dia y la hora en la que desea hacer su reserva',
            style: TextStyle(fontSize: 14, ),
          ),
          SizedBox(height: 20),
          Text(
            'Fecha y Hora Seleccionadas:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            _con.selectedDateTime.toLocal().toString(),
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightGreen,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            onPressed: () {
              _con.selectDateAndTime();
            },
            child: Text(
              'Seleccionar Día',
              style: TextStyle(fontSize: 18),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightGreen,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            onPressed: () {
              _selectTime(context);
            },
            child: Text(
              'Seleccionaraaa Hora',
              style: TextStyle(fontSize: 18),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightGreen,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            onPressed: () {
              _con.EnviarDatos(context!);
            },
            child: Text(
              'Buscar Disponibilidad',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  List<String> get availableTimes {
    return ['7:00', '8:00', '9:00', '11:00', '12:00']; // Lista de horas disponibles
  }

  Future<void> _selectTime(BuildContext context) async {
    // Define las horas disponibles como enteros (sin minutos visuales)
    List<String> availableTimes = List.generate(24, (index) => '${index}');

    String? selectedTime = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: Text('Seleccionaaaa la Hora'),
          children: availableTimes.map((time) {
            return SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, time);
              },
              child: Text('$time:00'), // Si prefieres, puedes eliminar ':00' aquí.
            );
          }).toList(),
        );
      },
    );

    if (selectedTime != null) {
      setState(() {
        // Parseamos la hora seleccionada y forzamos los minutos a 00
        _con.selectedDateTime = DateTime(
          _con.selectedDateTime.year,
          _con.selectedDateTime.month,
          _con.selectedDateTime.day,
          int.parse(selectedTime),
          0, // Siempre 00
        );
      });
    }
  }


  Widget _menuDrawer() {
    return GestureDetector(
        onTap: _con.openDrawer,
        child: Container(
          margin: EdgeInsets.only(left: 20),
          alignment: Alignment.centerLeft,
          child: Image.asset(
            'assets/img/camerino.png',
            width: 60,
            height: 60,
          ),
        ));
  }

  Widget _drawer() {
    return Drawer(
      child: ListView(padding: EdgeInsets.zero, children: [
        DrawerHeader(
            decoration: BoxDecoration(color: MyColors.primaryColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_con.user?.name ?? ''} ${_con.user?.lastname ?? ''}',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                  maxLines: 1,
                ),
                Text(
                  _con.user?.email ?? '',
                  style: TextStyle(
                      fontSize: 13,
                      color: Color.fromARGB(255, 230, 228, 228),
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic),
                  maxLines: 1,
                ),
                Text(
                  _con.user?.phone ?? '',
                  style: TextStyle(
                      fontSize: 13,
                      color: Color.fromARGB(255, 230, 228, 228),
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic),
                  maxLines: 1,
                ),
                Container(
                  height: 60,
                  margin: EdgeInsets.only(top: 10),
                  child: FadeInImage(
                    image: NetworkImage(_con.user?.image ?? ''),
                    fit: BoxFit.contain,
                    fadeInDuration: Duration(milliseconds: 50),
                    placeholder: AssetImage('assets/img/no-image.png'),
                  ),
                )
              ],
            )),

        ListTile(
          onTap: _con.gotoUpdate,
          title: Text('Editar perfil'),
          trailing: Icon(Icons.edit_outlined),
        ),
        ListTile(
          onTap: _con.goToOrdersList,
          title: Text('Mis reservas '),
          trailing: Icon(Icons.sports_soccer_outlined),
        ),
        _con.user != null
            ? _con.user!.roles!.length > 1
            ? ListTile(
          onTap: _con.gotoRoles,
          title: Text('Seleccionar rol'),
          trailing: Icon(Icons.person_outline),
        )
            : Container()
            : Container(),
        ListTile(
          onTap: _con.logout,
          title: Text('Cerrar sesion'),
          trailing: Icon(Icons.power_settings_new),
        ),
      ]),
    );
  }


  Widget _shoppingBag() {
    return GestureDetector(
      onTap: _con.gotoOrderCreatePage,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(right: 15, top: 13),
            child: Image.asset(
              'assets/img/menu.png', // Cambia esto por la ruta de tu imagen
              width: 64,
              height: 64,
            ),
          ),
          Positioned(
            right: 16,
            top: 15,
            child: Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
