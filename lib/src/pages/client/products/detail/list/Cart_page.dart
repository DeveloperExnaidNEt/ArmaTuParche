import 'package:flutter/material.dart';
import '../../../../../models/carrito.dart';
import '../../../../../models/order.dart';
import '../../../../../models/product.dart';
import '../../../../../models/response_api.dart';
import '../../../../../models/user.dart';
import '../../../../../provider/orders_provider.dart';
import '../../../../../utils/my_colors.dart';
import '../../../../../utils/shared_pref.dart';

class CartPage extends StatefulWidget {
  final CartModel cart;
  final String selectedDate;
  final String selectedTime;

  CartPage({
    required this.cart,
    required this.selectedDate,
    required this.selectedTime,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  Future<void> createOrder(BuildContext context) async {
    OrdersProvider _ordersProvider = OrdersProvider();
    var userData = await SharedPref().read('user');

    if (userData == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: Inicie sesión de nuevo')));
      return;
    }

    User user = User.fromJson(userData);

    if (user.id != null) {
      Order order = Order(
        client: user,
        products: widget.cart.products,
        diareserva: widget.selectedDate,
        horainicioreserva: widget.selectedTime,
        status: 'PAGADO',
      );

      try {
        ResponseApi? responseApi = await _ordersProvider.create(order);

        if (responseApi != null && responseApi.success!) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(responseApi.message ?? 'Reserva creada con éxito'), backgroundColor: Colors.green),
          );
          widget.cart.products.clear();
          Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${responseApi?.message ?? "No se pudo crear"}'), backgroundColor: Colors.redAccent),
          );
        }
      } catch (e) {
        print('Error al crear la orden: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double totalPrice = widget.cart.products.fold(0.0, (sum, product) => sum + (product.price ?? 0.0));

    return Scaffold(
      /// 🔥 HEADER CON IDENTIDAD VISUAL
      appBar: AppBar(
        elevation: 4,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ Color.fromARGB(255, 15, 101, 19),
                Color.fromARGB(255, 0, 36, 15), ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('RESUMEN DE RESERVA', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'NimbusSans')),
            Text('${widget.selectedDate} | ${widget.selectedTime}', style: TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
      ),

      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/img/fondoproducto.png"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),
        child: widget.cart.products.isEmpty
            ? _emptyCart()
            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(15),
                itemCount: widget.cart.products.length,
                itemBuilder: (context, index) {
                  return _itemCart(widget.cart.products[index]);
                },
              ),
            ),

            /// 🔥 SECCIÓN DE TOTAL Y PAGOS
            _checkoutSection(totalPrice),
          ],
        ),
      ),
    );
  }

  /// 🔥 ITEM DEL CARRITO ESTILIZADO
  Widget _itemCart(Product product) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: MyColors.primaryOpacityColor, width: 1.5), // Borde naranja
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(product.image1!, width: 60, height: 60, fit: BoxFit.cover),
        ),
        title: Text(product.name!, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
        subtitle: Text('\$${product.price!.toStringAsFixed(0)}', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16)),
        trailing: IconButton(
          icon: Icon(Icons.delete_sweep, color: Colors.redAccent, size: 30),
          onPressed: () {
            setState(() {
              widget.cart.removeProduct(product);
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${product.name} eliminado')),
            );
          },
        ),
      ),
    );
  }

  /// 🔥 SECCIÓN INFERIOR DE PAGO
  Widget _checkoutSection(double total) {
    return Container(
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)]
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL A PAGAR:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[700])),
              Text('\$${total.toStringAsFixed(0)}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
            ],
          ),
          SizedBox(height: 20),

          /// BOTÓN PAGAR EN CANCHA (Verde)
          _actionButton(
            text: 'PAGAR EN CANCHA',
            icon: Icons.storefront,
            color1: Colors.green,
            color2: Color(0xFF66BB6A),
            onTap: () => createOrder(context),
          ),

          SizedBox(height: 12),

          /// BOTÓN PAGAR AHORA (Naranja)
          _actionButton(
            text: 'PAGAR CON TARJETA',
            icon: Icons.credit_card,
            color1: MyColors.primaryOpacityColor,
            color2: Color(0xFFFFB74D),
            onTap: () {
              Navigator.pushNamed(context, 'client/payments/create', arguments: {
                'selectedDate': widget.selectedDate,
                'selectedTime': widget.selectedTime,
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _actionButton({required String text, required IconData icon, required Color color1, required Color color2, required VoidCallback onTap}) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(colors: [color1, color2]),
          boxShadow: [BoxShadow(color: color1.withOpacity(0.3), blurRadius: 5, offset: Offset(0, 4))]
      ),
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.white),
        label: Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))
        ),
      ),
    );
  }

  Widget _emptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.white24),
          SizedBox(height: 20),
          Text('Tu carrito está vacío', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          Text('¡Busca un parche y reserva!', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}