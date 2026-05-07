import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/pages/client/products/list/client_products_list_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';

class ClientProductsListPage extends StatefulWidget {
  const ClientProductsListPage({Key? key}) : super(key: key);

  @override
  State<ClientProductsListPage> createState() => _ClientProductsListPageState();
}

class _ClientProductsListPageState extends State<ClientProductsListPage> {
  ClientProductsListController _con = ClientProductsListController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _con.init(context, refresh);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _con.key,
      drawer: _drawer(),

      /// 🔥 APPBAR CON TU IDENTIDAD (Verde a Naranja)
      appBar: AppBar(
        elevation: 4,
        automaticallyImplyLeading: false, // Quitamos el icono por defecto para usar el nuestro
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 15, 101, 19), 
                Color.fromARGB(255, 0, 36, 15), 
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Row(
          children: [
            GestureDetector(
              onTap: () => _con.key.currentState?.openDrawer(),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 18,
                child: ClipOval(
                  child: Image.asset('assets/img/logo.png', fit: BoxFit.cover),
                ),
              ),
            ),
            SizedBox(width: 12),
            Text(
              'ARMA TU PARCHE',
              style: TextStyle(
                  fontFamily: 'NimbusSans',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  letterSpacing: 1.1,
                  color: MyColors.primaryColor
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFF080C0A),
        ),
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
          children: [
            /// 🔥 SALUDO DINÁMICO
            Text(
              '¡Hola, ${_con.user?.name ?? ''}!',
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black, blurRadius: 2, offset: Offset(1,1))]
              ),
            ),
            Text(
              '¿Qué quieres hacer hoy?',
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  fontStyle: FontStyle.italic
              ),
            ),

            SizedBox(height: 25),

            /// 🔥 CAROUSEL DE NOVEDADES
            _carousel(),

            SizedBox(height: 30),

            /// 🔥 SECCIÓN DE EXPLORACIÓN
            Row(
              children: [
                Icon(Icons.explore, color: MyColors.primaryOpacityColor, size: 20),
                SizedBox(width: 8),
                Text(
                  'EXPLORAR SERVICIOS',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2
                  ),
                ),
              ],
            ),
            Divider(color: MyColors.primaryOpacityColor.withOpacity(0.5), thickness: 1),
            SizedBox(height: 15),

            _modernCard(
              image: "assets/img/img.jpg",
              text: "RESERVAR CANCHAS",
              icon: Icons.sports_tennis,
              onTap: () => Navigator.pushNamed(context, 'client/calendar/disponible'),
            ),

            _modernCard(
              image: "assets/img/img2.jpg",
              text: "MURO SOCIAL",
              icon: Icons.people_alt,
              onTap: () => Navigator.pushNamed(context, 'page/socialwall/list'),
            ),

            _modernCard(
              image: "assets/img/fondo_equipo.jpg",
              text: "BUSCAR EQUIPOS",
              icon: Icons.group_work,
              onTap: () => Navigator.pushNamed(context, 'page/team'),
            ),

            SizedBox(height: 30),

            /// 🔥 FOOTER
            Center(
              child: Column(
                children: [
                  Image.asset('assets/img/logo.png', height: 40, opacity: const AlwaysStoppedAnimation(.5)),
                  SizedBox(height: 5),
                  Text(
                    '© 2026 ArmaTuParche - V 1.0',
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 🔥 CARD MODERNA (Borde Naranja)
  Widget _modernCard({
    required String image,
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150,
        margin: EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: MyColors.primaryOpacityColor, width: 2), // Borde naranja consistente
          boxShadow: [
            BoxShadow(color: Colors.black87, blurRadius: 10, offset: Offset(0, 5))
          ],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
            Positioned(
              bottom: 15,
              left: 15,
              child: Row(
                children: [
                  Icon(icon, color: MyColors.primaryOpacityColor, size: 28),
                  SizedBox(width: 10),
                  Text(
                    text,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 CAROUSEL ESTILIZADO
  Widget _carousel() {
    return SizedBox(
      height: 180,
      child: PageView(
        controller: PageController(viewportFraction: 0.9),
        children: [
          _banner("assets/img/img.jpg", "Nuevas canchas de Padel"),
          _banner("assets/img/img2.jpg", "Torneo de Relámpago este mes"),
          _banner("assets/img/fondo_equipo.jpg", "Arma tu equipo ahora"),
        ],
      ),
    );
  }

  Widget _banner(String img, String title) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white24)
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(img, fit: BoxFit.cover),
            Container(color: Colors.black26),
            Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 🔥 DRAWER CON TU IDENTIDAD
  Widget _drawer() {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color.fromARGB(255, 15, 101, 19), 
                Color.fromARGB(255, 0, 36, 15), ],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(_con.user?.image ?? ''),
                  radius: 35,
                  backgroundColor: Colors.white,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${_con.user?.name ?? ''}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('${_con.user?.email ?? ''}', style: TextStyle(color: Colors.white70, fontSize: 12), maxLines: 1),
                    ],
                  ),
                )
              ],
            ),
          ),
          _drawerItem(Icons.person, 'Mi Perfil', _con.gotoUpdate),
          _drawerItem(Icons.history, 'Mis Reservas', _con.goToOrdersList),
          if (_con.user != null && _con.user!.roles!.length > 1)
            _drawerItem(Icons.swap_horiz, 'Cambiar de Rol', _con.gotoRoles),
          Spacer(),
          Divider(),
          _drawerItem(Icons.power_settings_new, 'Cerrar Sesión', _con.logout, color: Colors.redAccent),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap, {Color color = Colors.black87}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
    );
  }

  void refresh() => setState(() {});
}