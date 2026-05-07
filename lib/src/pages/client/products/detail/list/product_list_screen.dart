

import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/pages/client/products/detail/list/client_products_list_controller.dart';
import '../../../../../utils/my_colors.dart';
import '../client_products_detail_page.dart';

class ProductListScreen extends StatelessWidget {
  final List<Product> products;
  final String? selectedDate;
  final String? selectedTime;
  final ClientProductsListController _controller = ClientProductsListController();


  ProductListScreen({
    required this.products,
     this.selectedDate,
     this.selectedTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(210),
        child: AppBar(
          automaticallyImplyLeading: false,
          actions: [_shoppingBag()],
          flexibleSpace: Stack(
            children: [
              // Widget para la imagen de fondo
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/img/fondoproducto.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Column(
                children: [
                  SizedBox(height: 40),
                  _menuDrawer(),
                  SizedBox(height: 10),
                  Container(
                    color: Colors.green.withOpacity(0.8),
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          'Fecha y Hora Seleccionadas:',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Fecha: $selectedDate - Hora: $selectedTime',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Canchas Disponibles',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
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
            _buildProductList(),
            SizedBox(height: 15),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              // Navegar a la página anterior
              Navigator.of(context).pop();
            },
            tooltip: 'Volver',
            child: Icon(Icons.arrow_back),
          ),
          SizedBox(height: 10),
          FloatingActionButton.extended(
            onPressed: () {
              // Agregar funcionalidad para consultar de nuevo
            },
            label: Text('Consultar de Nuevo'),
            icon: Icon(Icons.refresh),
            backgroundColor: Colors.green,
          ),
        ],
      ),
    );
  }


  Widget _buildProductList() {
    return Expanded(
      child: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return _cardProduct(products[index], context);
        },
      ),
    );
  }


  Widget _cardProduct(Product product, BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.openBottomSheet(
          context,
          product,
          selectedDate: selectedDate,
          selectedTime: selectedTime,
        );
      },
      child: Container(
        height: 330,
        child: Card(
          elevation: 3.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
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
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      product.name ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Descripcióne: ${product.description ?? ''}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    SizedBox(height: 5),
                    Text(
                      ' ${getCategoryText(product.idCategory!)} personas',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Precio x Hora: ${product.price ?? 0}\$',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Tap Para Seleccionar \n esta cancha',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10),textAlign: TextAlign.right,
                    ),


                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getCategoryText(int idCategory) {
    String categoryText = '';

    if (idCategory == 1) {
      categoryText = 'Futbol 5';
    } else if (idCategory == 2) {
      categoryText = 'Futbol 7';
    } else if (idCategory == 3) {
      categoryText = 'Futbol 11';
    }

    return categoryText;
  }

  Widget _menuDrawer() {
    return GestureDetector(
        onTap: _controller.openDrawer,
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
                  '${_controller.user?.name ?? ''} ${_controller.user?.lastname ?? ''}',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                  maxLines: 1,
                ),
                Text(
                  _controller.user?.email ?? '',
                  style: TextStyle(
                      fontSize: 13,
                      color: Color.fromARGB(255, 230, 228, 228),
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic),
                  maxLines: 1,
                ),
                Text(
                  _controller.user?.phone ?? '',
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
                    image: NetworkImage(_controller.user?.image ?? ''),
                    fit: BoxFit.contain,
                    fadeInDuration: Duration(milliseconds: 50),
                    placeholder: AssetImage('assets/img/no-image.png'),
                  ),
                )
              ],
            )),

        ListTile(
          onTap: _controller.gotoUpdate,
          title: Text('Editar perfil'),
          trailing: Icon(Icons.edit_outlined),
        ),
        ListTile(
          onTap: _controller.goToOrdersList,
          title: Text('Mis reservas '),
          trailing: Icon(Icons.sports_soccer_outlined),
        ),
        _controller.user != null
            ? _controller.user!.roles!.length > 1
            ? ListTile(
          onTap: _controller.gotoRoles,
          title: Text('Seleccionar rol'),
          trailing: Icon(Icons.person_outline),
        )
            : Container()
            : Container(),
        ListTile(
          onTap: _controller.logout,
          title: Text('Cerrar sesion'),
          trailing: Icon(Icons.power_settings_new),
        ),
      ]),
    );
  }

  Widget _shoppingBag() {
    return GestureDetector(
      onTap: _controller.gotoOrderCreatePage,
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
