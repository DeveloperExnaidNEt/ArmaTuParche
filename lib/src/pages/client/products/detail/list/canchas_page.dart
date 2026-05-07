import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../../../../models/carrito.dart';
import '../../../../../models/product.dart';
import '../../../../../utils/my_colors.dart';
import 'Cart_page.dart';

class ProductPage extends StatefulWidget {
  final String status;
  final String selectedDate;
  final String selectedTime;
  final List<Product> products;

  ProductPage({
    required this.status,
    required this.selectedDate,
    required this.selectedTime,
    required this.products,
  });

  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  late List<Product> availableProducts;
  late Map<int, List<Product>> productsByCategory;
  late Map<int, String> categoryNames;
  late CartModel cart;

  final Map<int, String> staticCategories = {
    1: 'Baloncesto', 2: 'Billar', 3: 'Bolirana', 4: 'Boxeo', 5: 'Bolos',
    6: 'Fútbol 11', 7: 'Fútbol 5', 8: 'Fútbol 8', 9: 'Microfútbol',
    10: 'Pádel', 11: 'Paintball', 12: 'Patinaje', 13: 'Rana', 14: 'Squash',
    15: 'Tejo', 16: 'Tenis', 17: 'Tenis de mesa', 18: 'Voleibol',
  };

  @override
  void initState() {
    super.initState();
    cart = CartModel();
    availableProducts = widget.products;

    categoryNames = {};
    for (var product in availableProducts) {
      if (product.idCategory != null) {
        categoryNames[product.idCategory!] = staticCategories[product.idCategory!] ?? "Otros";
      }
    }

    productsByCategory = {};
    for (var product in availableProducts) {
      int categoryId = product.idCategory ?? 0;
      if (!productsByCategory.containsKey(categoryId)) {
        productsByCategory[categoryId] = [];
      }
      productsByCategory[categoryId]!.add(product);
    }
  }

  /// 🔥 MODAL DE PRODUCTO (Borde Naranja)
  void showProductModal(Product product) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
              side: BorderSide(color: MyColors.primaryOpacityColor, width: 2) // Borde naranja consistente
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(23)),
                      child: CarouselSlider(
                        options: CarouselOptions(height: 250, viewportFraction: 1.0, autoPlay: true),
                        items: [
                          if(product.image1 != null) Image.network(product.image1!, fit: BoxFit.cover, width: double.infinity),
                          if(product.image2 != null) Image.network(product.image2!, fit: BoxFit.cover, width: double.infinity),
                          if(product.image3 != null) Image.network(product.image3!, fit: BoxFit.cover, width: double.infinity),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 10, right: 10,
                      child: CircleAvatar(
                        backgroundColor: Colors.black45,
                        child: IconButton(icon: Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name ?? '', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'NimbusSans')),
                      SizedBox(height: 10),
                      Text(product.description ?? '', style: TextStyle(color: Colors.grey[700])),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Icon(Icons.location_on, color: MyColors.primaryOpacityColor, size: 18),
                          SizedBox(width: 5),
                          Expanded(child: Text(product.direction ?? 'No especificada', style: TextStyle(fontWeight: FontWeight.bold))),
                        ],
                      ),
                      SizedBox(height: 15),
                      Text('Precio: \$${product.price?.toStringAsFixed(0) ?? '0'}',
                          style: TextStyle(fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold)
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(colors: [MyColors.primaryOpacityColor, MyColors.primaryOpacityColor])
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        cart.addProduct(product);
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${product.name} agregado al carrito'), backgroundColor: MyColors.primaryOpacityColor),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent, shadowColor: Colors.transparent,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: Text('RESERVAR CANCHA', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// 🔥 CARD DE PRODUCTO (Consistente con los demás estilos)
  Widget buildProductCard(Product product) {
    return GestureDetector(
      onTap: () => showProductModal(product),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: MyColors.primaryOpacityColor, width: 2),
          boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 4))],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              child: Image.network(
                product.image1 ?? '',
                height: 160, width: double.infinity, fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.name ?? '', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                        Text(product.direction ?? '', style: TextStyle(color: Colors.grey, fontSize: 12), maxLines: 1),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(15)),
                    child: Text('\$${product.price?.toStringAsFixed(0)}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 4,
        title: Column(
          children: [
            Text('CANCHAS DISPONIBLES', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'NimbusSans',color: MyColors.primaryColor)),
            Text('${widget.selectedDate} | ${widget.selectedTime}', style: TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color.fromARGB(255, 15, 101, 19),Color.fromARGB(255, 0, 36, 15)],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_checkout, color: Colors.white, size: 28),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => CartPage(cart: cart, selectedDate: widget.selectedDate, selectedTime: widget.selectedTime),
                  ));
                },
              ),
            ],
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFF080C0A),),
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: 20),
          children: productsByCategory.entries.map((entry) {
            String categoryName = categoryNames[entry.key] ?? 'Otros';
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔥 CATEGORÍA ESTILO CÁPSULA
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [Color(0xFF81C784), Colors.green]),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)]
                    ),
                    child: Text(categoryName.toUpperCase(), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                  ),
                ),
                ...entry.value.map(buildProductCard).toList(),
                SizedBox(height: 10),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}