import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/models/categoryenvios.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/models/servicios.dart';
import 'package:armatuparceh/src/pages/client/servicios/list/client_servicios_list_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import 'package:armatuparceh/src/widgets/no_data_widget.dart';


class ClientServiciosLlistPage extends StatefulWidget {
  const ClientServiciosLlistPage({Key? key}) : super(key: key);

  @override
  State<ClientServiciosLlistPage> createState() =>
      _ClientServiciosLlistPageState();
}

class _ClientServiciosLlistPageState extends State<ClientServiciosLlistPage> {
  ClientServiciosListController _con = new ClientServiciosListController(); 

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
      length: _con.categories.length,
      child: Scaffold(
        key: _con.key,
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(270),
            child: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: MyColors.primaryColor,
              actions: [_shoppingBag()],

              flexibleSpace: Column(children: [
                
                SizedBox(height: 40),
                _menuDrawer(),
                SizedBox(height: 15),
                _textFieldSearch(),
                SizedBox(height: 15), 


              ]),

              bottom: TabBar(
                  indicatorColor: Color.fromARGB(255, 198, 212, 4),
                  labelColor: MyColors.primaryColorDark,
                  unselectedLabelColor: Colors.black87,
                  isScrollable: true,
                  tabs: List<Widget>.generate(_con.categories.length, (index) {
                    return Tab(
                      child: Text(_con.categories[index].name ?? ''),
                    );
                  })),

            )
        ),
        drawer: _drawer(),
        body: Container(
          decoration: new BoxDecoration(
            image: new DecorationImage(image: new AssetImage("assets/img/fondoproducto.png"), fit: BoxFit.cover,),
          ),


          child:

          TabBarView(
            children:
             _con.categories.map((CategoryEnvios category) {
              return FutureBuilder(
                future: _con.getProducts(category.id!,_con.productName),
                builder: (context, AsyncSnapshot<List<Servicio>> snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data!.length > 0) {
                      return GridView.builder(
                          padding:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, childAspectRatio: 0.7),
                          itemCount: snapshot.data?.length ?? 0,
                          itemBuilder: (_, index) {
                            return _cardProduct(snapshot.data![index]);
                          });
                    } else {
                      return NoDataWidget(
                        text: 'no hay productos disponibles',
                      );
                    }
                  } else {
                    return NoDataWidget(
                      text: 'no hay productos disponibles',
                    );
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }



  Widget _cardProduct(Servicio product) {
    return GestureDetector(
      onTap: () {
        _con.openBottomSheet(product);
      },
      child: Container(
        height: 330,
        child: Card(
          elevation: 3.0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Stack(
            children: [
              Positioned(
                  top: -1.0,
                  right: -1.0,
                  child: Container(
                    width: 120,
                    height: 40,
                    decoration: BoxDecoration(
                        color: MyColors.primaryColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          topRight: Radius.circular(20),
                        )),
                    child:
                    Container(
                      padding: EdgeInsets.all(8),
                      child: Text(
                          'Agregar al Carrito',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold,color: Colors.white),


                      ),
                    ),
                  )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 150,
                    margin: EdgeInsets.only(top: 20),
                    width: MediaQuery.of(context).size.width * 0.45,
                    padding: EdgeInsets.all(20),
                    child: FadeInImage(
                      image: NetworkImage(product.image1 ?? ''),
                      fit: BoxFit.contain,
                      fadeInDuration: Duration(milliseconds: 50),
                      placeholder: AssetImage('assets/img/no-image.png'),
                    ),

                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 33,
                    child: Text(
                      product.name ?? '',
                      /*product.name ?? '',*/
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14, fontFamily: 'NimbusSans',),
                    ),
                  ),
                  Spacer(),
                  
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _textFieldSearch() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        onChanged:_con.onChangedText,
        decoration: InputDecoration(
          hintText: 'Buscar Producto o Servicio',
          suffixIcon: Icon(
            Icons.search,
            color: Colors.white54,
          ),
          hintStyle: TextStyle(
              fontSize: 17, color: Colors.black38),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide:
                  BorderSide(color: Color.fromARGB(255, 252, 248, 248))),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: MyColors.primaryColorDark)),
          contentPadding: EdgeInsets.all(15),
        ),
      ),
    );
  }

  Widget _menuDrawer() {
    return GestureDetector(
        onTap: _con.openDrawer,
        child: Container(
          margin: EdgeInsets.only(left: 20),
          alignment: Alignment.centerLeft,
          child: Image.asset(
            'assets/img/menu.png',
            width: 20,
            height: 20,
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
          title: Text('Mis pedidos '),
          trailing: Icon(Icons.shopping_cart_outlined),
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
      onTap: _con.gotoOrderServicioCreatePage,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(right: 15, top: 13),
            child: Icon(
              Icons.shopping_bag_outlined,
              color: Colors.black,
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
                    borderRadius: BorderRadius.all(Radius.circular(30))),
              ))
        ],
      ),
    );
  }

  void refresh() {
    setState(() {});
  }


}

