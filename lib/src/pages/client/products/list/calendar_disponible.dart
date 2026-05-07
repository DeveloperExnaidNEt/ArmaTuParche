import 'package:flutter/material.dart';
import '../../../../utils/my_colors.dart';
import '../detail/list/client_products_list_controller.dart';
import 'package:intl/intl.dart'; // Para formatear mejor la fecha

class DateTimeSelectionPagedisponible extends StatefulWidget {
  @override
  _DateTimeSelectionPagedisponibleState createState() => _DateTimeSelectionPagedisponibleState();
}

class _DateTimeSelectionPagedisponibleState extends State<DateTimeSelectionPagedisponible> {

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  DateTime selectedDateTime = DateTime.now();
  ClientProductsListController _con = ClientProductsListController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _con.init(context, () {
        if(mounted) setState(() {});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _drawer(),
      body: Stack(
        children: [
          /// 🔥 FONDO
         Positioned.fill(
            child: Container(
              color: const Color(0xFF080C0A), // El color oscuro que definimos antes
            ),
          ),

          /// 🔥 CONTENIDO
          Column(
            children: [
              /// 🔥 HEADER CON DEGRADÉ (Verde a Naranja)
              Container(
                height: 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                       Color.fromARGB(255, 15, 101, 19),
                       Color.fromARGB(255, 0, 36, 15), 
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 2))],
                ),
                child: SafeArea(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => _scaffoldKey.currentState?.openDrawer(),
                        child: Container(
                          margin: EdgeInsets.only(left: 20),
                          child: Image.asset('assets/img/camerino.png', width: 45, height: 45),
                        ),
                      ),
                      Text(
                        'RESERVAR CANCHA',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'NimbusSans',
                            letterSpacing: 1.2
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ),

              /// CONTENIDO CENTRAL
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(25),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9), // Fondo blanco semi-transparente para resaltar el naranja
                        borderRadius: BorderRadius.circular(30),
                        // Borde naranja como en las cards de roles
                        border: Border.all(color: MyColors.primaryOpacityColor, width: 3),
                        boxShadow: [
                          BoxShadow(color: Colors.black45, blurRadius: 15, offset: Offset(0, 8))
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.event_available, size: 50, color: MyColors.primaryOpacityColor),
                          SizedBox(height: 10),
                          Text(
                            'HORARIO DE RESERVA',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black87,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'NimbusSans'
                            ),
                          ),
                          SizedBox(height: 25),

                          // Card de Información (Fecha y Hora seleccionada)
                          _infoCard(
                            icon: Icons.calendar_month,
                            title: "Fecha:",
                            text: DateFormat('dd/MM/yyyy').format(selectedDateTime),
                          ),
                          SizedBox(height: 10),
                          _infoCard(
                            icon: Icons.access_time_filled,
                            title: "Hora:",
                            text: DateFormat('hh:00 a').format(selectedDateTime),
                          ),

                          SizedBox(height: 30),

                          // Botones de acción
                          Row(
                            children: [
                              Expanded(
                                child: _actionButton(
                                  icon: Icons.date_range,
                                  text: "Fecha",
                                  onTap: _showDatePicker,
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: _actionButton(
                                  icon: Icons.timer,
                                  text: "Hora",
                                  onTap: _showTimePicker,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 35),

                          // Botón Confirmar (Naranja con Degradé)
                          Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                gradient: LinearGradient(
                                    colors: [Color.fromARGB(255, 15, 101, 19), Color.fromARGB(255, 0, 36, 15), ]
                                )
                            ),
                            child: ElevatedButton(
                              onPressed: () => _con.EnviarDatos(context, selectedDateTime),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                              ),
                              child: Text(
                                'CONFIRMAR RESERVA',
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoCard({required IconData icon, required String title, required String text}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
          color: MyColors.primaryOpacityColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: MyColors.primaryOpacityColor.withOpacity(0.3))
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange),
          SizedBox(width: 15),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
          SizedBox(width: 10),
          Text(text, style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _actionButton({required IconData icon, required String text, required VoidCallback onTap}) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.orange,
        side: BorderSide(color: Colors.orange),
        elevation: 0,
        padding: EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  // --- MÉTODOS DE SELECCIÓN (Sin cambios en lógica) ---
  Future<void> _showDatePicker() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: Colors.orange, onPrimary: Colors.white, onSurface: Colors.black),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        selectedDateTime = DateTime(picked.year, picked.month, picked.day, selectedDateTime.hour, 0);
      });
    }
  }

  Future<void> _showTimePicker() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(selectedDateTime),
    );
    if (picked != null) {
      setState(() {
        selectedDateTime = DateTime(selectedDateTime.year, selectedDateTime.month, selectedDateTime.day, picked.hour, 0);
      });
    }
  }

  Widget _drawer() {
    return Drawer(
      child: ListView(padding: EdgeInsets.zero, children: [
        DrawerHeader(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF81C784), Color(0xFFFFB74D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${_con.user?.name ?? ''} ${_con.user?.lastname ?? ''}',
                style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Text(_con.user?.email ?? '',
                style: TextStyle(fontSize: 13, color: Colors.white70, fontStyle: FontStyle.italic),
              ),
              SizedBox(height: 10),
              CircleAvatar(
                backgroundImage: NetworkImage(_con.user?.image ?? ''),
                radius: 30,
                backgroundColor: Colors.white,
              )
            ],
          ),
        ),
        _drawerItem(Icons.edit, 'Editar perfil', _con.gotoUpdate),
        _drawerItem(Icons.sports_soccer, 'Mis reservas', _con.goToOrdersList),
        if (_con.user != null && _con.user!.roles!.length > 1)
          _drawerItem(Icons.people, 'Seleccionar rol', _con.gotoRoles),
        _drawerItem(Icons.logout, 'Cerrar sesión', _con.logout, color: Colors.redAccent),
      ]),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap, {Color color = Colors.black87}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
    );
  }
}