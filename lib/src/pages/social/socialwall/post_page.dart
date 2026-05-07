import 'package:armatuparceh/src/models/coment.dart';
import 'package:armatuparceh/src/models/post.dart';
import 'package:armatuparceh/src/pages/social/socialwall/post_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import '../../../widgets/no_data_widget.dart';
import '../../client/products/detail/list/client_products_list_controller.dart';

class PostListPage extends StatefulWidget {
  const PostListPage({Key? key}) : super(key: key);

  @override
  State<PostListPage> createState() => PostListPageState();
}

class PostListPageState extends State<PostListPage> {

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  PostController _con = PostController();
  ClientProductsListController _con2 = ClientProductsListController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _con.status.length,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: _drawer(),
        body: Stack(
          children: [
            /// 🔥 FONDO DE PANTALLA
            Positioned.fill(
              child: Image.asset(
                'assets/img/fondo_social.png', // O assets/img/fondoproducto.png para consistencia total
                fit: BoxFit.cover,
              ),
            ),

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
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 2))
                    ],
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
                          'MURO SOCIAL',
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

                /// 🔥 TABS ESTILIZADAS
                Container(
                  color: Colors.black.withOpacity(0.5),
                  child: TabBar(
                    indicatorColor: MyColors.primaryOpacityColor,
                    labelColor: MyColors.primaryOpacityColor,
                    unselectedLabelColor: Colors.white,
                    indicatorWeight: 3,
                    isScrollable: true,
                    tabs: List.generate(_con.status.length, (index) {
                      return Tab(text: _con.status[index].toUpperCase());
                    }),
                  ),
                ),

                /// 🔥 FEED DE POSTS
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
                                return _feedPost(snapshot.data![index]);
                              },
                            );
                          } else {
                            return NoDataWidget(text: 'No hay publicaciones aún');
                          }
                        },
                      );
                    }).toList(),
                  ),
                )
              ],
            )
          ],
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: _con.gotoPostCreate,
          backgroundColor: MyColors.primaryOpacityColor,
          child: Icon(Icons.add, color: Colors.white, size: 30),
        ),
      ),
    );
  }

  /// 🔥 TARJETA DE PUBLICACIÓN ESTILO MODERNO (Borde Naranja)
  Widget _feedPost(Post post) {
    return GestureDetector(
      onTap: () => _showPostModal(post),
      child: Container(
        margin: EdgeInsets.only(bottom: 25),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: MyColors.primaryOpacityColor, width: 2), // Borde Naranja
          boxShadow: [
            BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 5))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER DEL POST
            ListTile(
              leading: CircleAvatar(
                backgroundColor: MyColors.primaryOpacityColor,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text(post.title ?? 'Sin título', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Publicado recientemente', style: TextStyle(fontSize: 12)),
              trailing: Icon(Icons.more_vert, color: Colors.grey),
            ),

            /// IMAGEN CON CLIP
            if (post.image1 != null)
              Container(
                width: double.infinity,
                height: 220,
                child: ClipRRect(
                  child: FadeInImage(
                    image: NetworkImage(post.image1!),
                    fit: BoxFit.cover,
                    placeholder: AssetImage('assets/img/no-image.png'),
                  ),
                ),
              ),

            /// CONTENIDO
            Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                post.contenido ?? '',
                style: TextStyle(fontSize: 14, color: Colors.black87),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            Divider(color: MyColors.primaryOpacityColor.withOpacity(0.3), thickness: 1),

            /// ACCIONES (Me gusta / Comentar)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _actionIconButton(Icons.favorite_border, "Me gusta"),
                  _actionIconButton(Icons.chat_bubble_outline, "Comentar"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionIconButton(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: MyColors.primaryOpacityColor, size: 20),
        SizedBox(width: 8),
        Text(text, style: TextStyle(color: MyColors.primaryOpacityColor, fontWeight: FontWeight.bold)),
      ],
    );
  }

  /// 🔥 MODAL DE COMENTARIOS (Estilo Naranja/Verde)
  void _showPostModal(Post post) async {
    await _con.getCommentsForPost(post);
    TextEditingController commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 15),
                    height: 5, width: 40,
                    decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                  ),
                  Text(post.title?.toUpperCase() ?? 'COMENTARIOS', style: TextStyle(fontWeight: FontWeight.bold, color: MyColors.primaryOpacityColor)),
                  Expanded(
                    child: FutureBuilder<List<Comment>>(
                      future: _con.getCommentsForPost(post),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) return Center(child: CircularProgressIndicator(color: MyColors.primaryOpacityColor));
                        return ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (_, i) {
                            final c = snapshot.data![i];
                            return ListTile(
                              leading: CircleAvatar(backgroundColor: Color(0xFF81C784), child: Icon(Icons.person, size: 20, color: Colors.white)),
                              title: Text(c.userName, style: TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text(c.commentText),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                    child: TextField(
                      controller: commentController,
                      decoration: InputDecoration(
                        hintText: 'Escribe un comentario...',
                        filled: true,
                        fillColor: Colors.white,
                        suffixIcon: IconButton(
                          icon: Icon(Icons.send, color: MyColors.primaryOpacityColor),
                          onPressed: () {
                            _con.createComment(post, commentController.text);
                            setModalState(() {});
                            commentController.clear();
                          },
                        ),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// 🔥 DRAWER (Consistente con Roles y Reservas)
  Widget _drawer() {
    return Drawer(
      child: ListView(padding: EdgeInsets.zero, children: [
        DrawerHeader(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF81C784), Color(0xFFFFB74D)],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${_con.user?.name ?? ''} ${_con.user?.lastname ?? ''}',
                  style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              Text(_con.user?.email ?? '',
                  style: TextStyle(fontSize: 13, color: Colors.white70, fontStyle: FontStyle.italic)),
              SizedBox(height: 10),
              CircleAvatar(
                backgroundImage: NetworkImage(_con.user?.image ?? ''),
                radius: 30, backgroundColor: Colors.white,
              )
            ],
          ),
        ),
        _drawerItem(Icons.edit, 'Editar perfil', _con2.gotoUpdate),
        _drawerItem(Icons.sports_soccer, 'Mis reservas', _con2.goToOrdersList),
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

  void refresh() {
    setState(() {});
  }
}