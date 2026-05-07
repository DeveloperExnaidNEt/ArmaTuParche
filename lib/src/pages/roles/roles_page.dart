import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/pages/roles/roles_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import '../../models/rol.dart';

class RolesPage extends StatefulWidget {
  const RolesPage({Key? key}) : super(key: key);

  @override
  State<RolesPage> createState() => _RolesPageState();
}

class _RolesPageState extends State<RolesPage> {
  RolesController _con = new RolesController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: AppBar(
          title: Text(
            'SELECCIONA TU ROL',
            style: TextStyle(
                fontFamily: 'NimbusSans',
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.5
            ),
          ),
          centerTitle: true,
          automaticallyImplyLeading: false,
          elevation: 4,
          // Aquí aplicamos el degradé de Verde Suave a Naranja
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 15, 101, 19), 
                Color.fromARGB(255, 0, 36, 15),  // Naranja suave/brillante
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/img/fondoproducto.png"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        child: Column(
          children: [
            _textSelectRol(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                children: _con.user != null
                    ? _con.user!.roles!.map((Rol rol) {
                  return _cardRol(rol);
                }).toList()
                    : [],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textSelectRol() {
    return Container(
      margin: EdgeInsets.only(top: 30, bottom: 20),
      child: Text(
        '¿Cómo quieres ingresar hoy?',
        style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontFamily: 'NimbusSans',
            fontWeight: FontWeight.bold,
            shadows: [Shadow(color: Colors.black, offset: Offset(1, 1), blurRadius: 4)]
        ),
      ),
    );
  }

  Widget _cardRol(Rol rol) {
    return GestureDetector(
      onTap: () {
        _con.goToPage(rol.route!);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 35),
        child: Column(
          children: [
            // Contenedor de la Imagen con Borde Naranja
            Container(
              height: 140,
              width: 140,
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                  // El borde naranja que pediste
                  border: Border.all(color: MyColors.primaryOpacityColor, width: 4.5),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.6),
                        blurRadius: 12,
                        offset: Offset(0, 6)
                    )
                  ]
              ),
              child: ClipOval(
                child: FadeInImage(
                  image: NetworkImage(rol.image ?? ''),
                  fit: BoxFit.cover,
                  fadeInDuration: Duration(milliseconds: 150),
                  placeholder: AssetImage('assets/img/no-image.png'),
                ),
              ),
            ),
            SizedBox(height: 15),
            // Etiqueta del Rol (Usando Naranja para hacer juego)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              decoration: BoxDecoration(
                  color: MyColors.primaryOpacityColor, // Fondo naranja para los botones
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(color: Colors.black45, blurRadius: 5, offset: Offset(0, 3))
                  ]
              ),
              child: Text(
                rol.name?.toUpperCase() ?? '',
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2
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