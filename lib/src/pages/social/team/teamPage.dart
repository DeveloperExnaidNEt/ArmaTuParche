import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/models/post.dart';
import 'package:armatuparceh/src/pages/social/team/teamController.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import '../../../widgets/no_data_widget.dart';

class TeamListPage extends StatefulWidget {
  const TeamListPage({Key? key}) : super(key: key);

  @override
  State<TeamListPage> createState() => TeamListPageState();
}

class TeamListPageState extends State<TeamListPage> {
  TeamController _con = TeamController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _con.init(context, refresh);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _con.status.length,
      child: Scaffold(
        key: _con.key,
        drawer: _drawer(), // Drawer personalizado

        body: Stack(
          children: [
            /// 🔥 FONDO DE PANTALLA
            Positioned.fill(
              child: Image.asset(
                'assets/img/fondo_equipos.png',
                fit: BoxFit.cover,
              ),
            ),

            Column(
              children: [
                /// 🔥 HEADER CON DEGRADÉ (Verde Suave a Naranja)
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
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 2))
                    ],
                  ),
                  child: SafeArea(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        /// BOTÓN MENÚ
                        IconButton(
                          icon: Image.asset('assets/img/camerino.png', width: 45, height: 45),
                          onPressed: () => _con.key.currentState?.openDrawer(),
                        ),

                        /// TÍTULO
                        Text(
                          'EQUIPOS DISPONIBLES',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'NimbusSans',
                              letterSpacing: 1.1
                          ),
                        ),

                        /// BOTÓN ATRÁS
                        IconButton(
                          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                ),

                /// 🔥 TABS ESTILIZADAS (Naranja/Blanco)
                Container(
                  color: Colors.black.withOpacity(0.5),
                  child: TabBar(
                    indicatorColor: MyColors.primaryOpacityColor,
                    labelColor: MyColors.primaryOpacityColor,
                    unselectedLabelColor: Colors.white,
                    indicatorWeight: 3,
                    isScrollable: true,
                    tabs: _con.status.map((s) => Tab(text: s.toUpperCase())).toList(),
                  ),
                ),

                /// 🔥 LISTADO DE EQUIPOS
                Expanded(
                  child: TabBarView(
                    children: _con.status.map((String status) {
                      return FutureBuilder(
                        future: _con.getPost(),
                        builder: (context, AsyncSnapshot<List<Post>> snapshot) {
                          if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                            return ListView.builder(
                              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                              itemCount: snapshot.data!.length,
                              itemBuilder: (_, index) {
                                return _socialCard(snapshot.data![index]);
                              },
                            );
                          }
                          return NoDataWidget(text: 'No hay equipos disponibles');
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),

        /// 🔥 BOTÓN FLOTANTE (Naranja)
        floatingActionButton: FloatingActionButton(
          onPressed: _con.gotoPostCreate,
          backgroundColor: MyColors.primaryOpacityColor,
          child: Icon(Icons.group_add, color: Colors.white, size: 30),
        ),
      ),
    );
  }

  /// 🔥 CARD DE EQUIPO (Borde Naranja)
  Widget _socialCard(Post post) {
    return GestureDetector(
      onTap: () => _showPostModal(post),
      child: Container(
        margin: EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: MyColors.primaryOpacityColor, width: 2.5), // Borde Naranja solicitado
          boxShadow: [
            BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 5))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER DEL EQUIPO
            ListTile(
              leading: CircleAvatar(
                backgroundColor: MyColors.primaryOpacityColor,
                child: Icon(Icons.group, color: Colors.white),
              ),
              title: Text(
                post.title ?? 'Equipo sin nombre',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text('¡Cupos disponibles!', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            ),

            /// IMAGEN DEL EQUIPO
            if (post.image1 != null)
              Container(
                width: double.infinity,
                height: 180,
                child: ClipRRect(
                  child: FadeInImage(
                    image: NetworkImage(post.image1!),
                    fit: BoxFit.cover,
                    placeholder: AssetImage('assets/img/no-image.png'),
                  ),
                ),
              ),

            /// DESCRIPCIÓN
            Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                post.contenido ?? '',
                style: TextStyle(fontSize: 14, color: Colors.black87),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            Divider(color: MyColors.primaryOpacityColor.withOpacity(0.2), height: 1),

            /// ACCIONES
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _actionRow(Icons.visibility, "Ver info", Colors.grey),
                  _actionRow(Icons.person_add, "Unirme ahora", MyColors.primaryOpacityColor),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        SizedBox(width: 5),
        Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
      ],
    );
  }

  /// 🔥 MODAL DE DETALLE (NO TOCADO FUNCIONALMENTE)
  void _showPostModal(Post post) async {
    final int equipoId = int.parse(post.id.toString());
    try { await _con.loadMembers(equipoId); } catch (e) { print(e); }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [ Color.fromARGB(255, 15, 101, 19), 
                Color.fromARGB(255, 0, 36, 15),],
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: EdgeInsets.only(left: 20, right: 20, top: 25, bottom: MediaQuery.of(context).viewInsets.bottom + 25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(10))),
                  SizedBox(height: 15),
                  Text(post.title?.toUpperCase() ?? 'EQUIPO', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
                  SizedBox(height: 15),
                  Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), border: Border.all(color: MyColors.primaryOpacityColor, width: 2)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(13),
                      child: post.image1 != null ? Image.network(post.image1!, height: 180, width: double.infinity, fit: BoxFit.cover) : Image.asset('assets/img/no-image.png', height: 180, fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(post.contenido ?? '', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.black87, fontStyle: FontStyle.italic)),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Icons.group, color: Colors.green),
                      SizedBox(width: 10),
                      Text('MIEMBROS (${_con.members.length})', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    ],
                  ),
                  Divider(color: MyColors.primaryOpacityColor),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      itemCount: _con.members.length,
                      itemBuilder: (_, i) => ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.person, color: Colors.white, size: 20)),
                        title: Text(_con.members[i].name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), gradient: LinearGradient(colors: [Colors.green, MyColors.primaryOpacityColor])),
                    child: ElevatedButton(
                      onPressed: () async {
                        await _con.joinTeam(int.parse(post.id.toString()));
                        await _con.loadMembers(int.parse(post.id.toString()));
                        setModalState(() {});
                        refresh();
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))),
                      child: Text('UNIRME AL EQUIPO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// 🔥 DRAWER (Consistencia total)
  Widget _drawer() {
    return Drawer(
      child: ListView(padding: EdgeInsets.zero, children: [
        DrawerHeader(
          decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF81C784), Color(0xFFFFB74D)])),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${_con.user?.name ?? ''}', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              CircleAvatar(backgroundImage: NetworkImage(_con.user?.image ?? ''), radius: 30)
            ],
          ),
        ),
        ListTile(leading: Icon(Icons.logout), title: Text('Cerrar sesión'), onTap: _con.logout),
      ]),
    );
  }

  void refresh() => setState(() {});
}