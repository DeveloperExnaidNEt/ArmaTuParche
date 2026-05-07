import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/models/order.dart';
import 'package:armatuparceh/src/pages/vendedores/orders/list/vendedores_order_list_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import '../../../../widgets/no_data_widget.dart';

class VendedoresOrdersListPage extends StatefulWidget {
  const VendedoresOrdersListPage({Key? key}) : super(key: key);

  @override
  State<VendedoresOrdersListPage> createState() => _VendedoresOrdersListPageState();
}

class _VendedoresOrdersListPageState extends State<VendedoresOrdersListPage> {
  VendedoresOrderListController _con = VendedoresOrderListController();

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
        key: _con.key,
        drawer: _drawer(),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: AppBar(
            automaticallyImplyLeading: false,
            elevation: 4,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color.fromARGB(255, 15, 101, 19), 
                Color.fromARGB(255, 0, 36, 15), ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    const SizedBox(height: 5),
                    _menuDrawer(),
                  ],
                ),
              ),
            ),
            bottom: TabBar(
              indicatorColor: Colors.white,
              indicatorWeight: 4,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.6),
              isScrollable: true,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              tabs: List<Widget>.generate(_con.status.length, (index) {
                return Tab(child: Text(_con.status[index].toUpperCase()));
              }),
            ),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF080C0A),
          ),
          child: TabBarView(
            children: _con.status.map((String status) {
              return FutureBuilder(
                future: _con.getOrders(status),
                builder: (context, AsyncSnapshot<List<Order>> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator(color: MyColors.primaryOpacityColor));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return NoDataWidget(text: 'Sin reservas en $status');
                  } else {
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (_, index) => _cardOrder(snapshot.data![index]),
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

  /// 🔥 CARD DE RESERVA TIPO TICKET
  Widget _cardOrder(Order order) {
    final Map<int, String> allCategories = {
      1: 'Baloncesto', 2: 'Billar', 3: 'Bolirana', 4: 'Boxeo', 5: 'Bolos',
      6: 'Fútbol 11', 7: 'Fútbol 5', 8: 'Fútbol 8', 9: 'Microfútbol',
      10: 'Pádel', 11: 'Paintball', 12: 'Patinaje', 13: 'Rana',
      14: 'Squash', 15: 'Tejo', 16: 'Tenis', 17: 'Tenis de mesa', 18: 'Voleibol',
    };

    int? categoryId = order.products?.first.idCategory;
    String categoryText = allCategories[categoryId] ?? 'General';

    return GestureDetector(
      onTap: () => _con.openBottomSheet(order),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border(
            left: BorderSide(color: MyColors.primaryOpacityColor, width: 8), // Acento naranja lateral
          ),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2))
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: const BorderRadius.only(topRight: Radius.circular(15)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('RESERVA #${order.id}', style: TextStyle(fontWeight: FontWeight.bold, color: MyColors.primaryOpacityColor)),
                  Text(order.diareserva ?? '', style: const TextStyle(fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  const Icon(Icons.sports_soccer, color: Colors.green, size: 40),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order.products?.first.name ?? "Cancha", style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('Categoría: $categoryText', style: const TextStyle(color: Colors.blueGrey)),
                        Text('Hora: ${order.horainicioreserva}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 15, color: Colors.grey),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.person, size: 18, color: MyColors.primaryOpacityColor),
                  const SizedBox(width: 8),
                  Text(
                    'Cliente: ${order.client?.name ?? ""} ${order.client?.lastname ?? ""}',
                    style: const TextStyle(fontStyle: FontStyle.italic, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _menuDrawer() {
    return GestureDetector(
      onTap: _con.openDrawer,
      child: Container(
        margin: const EdgeInsets.only(left: 20),
        alignment: Alignment.centerLeft,
        child: Image.asset('assets/img/camerino.png', width: 55, height: 55),
      ),
    );
  }

  Widget _drawer() {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color.fromARGB(255, 15, 101, 19), 
                Color.fromARGB(255, 0, 36, 15), ]),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(_con.user?.image ?? ''),
                  radius: 35,
                  backgroundColor: Colors.white,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${_con.user?.name ?? ''}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('${_con.user?.email ?? ''}', style: const TextStyle(color: Colors.white70, fontSize: 12), maxLines: 1),
                    ],
                  ),
                )
              ],
            ),
          ),
          _drawerItem(Icons.edit, 'Editar Perfil', _con.gotoUpdate),
          _drawerItem(Icons.add_circle, 'Crear Cancha', _con.gotoProductsCreate),
          if (_con.user != null && _con.user!.roles!.length > 1)
            _drawerItem(Icons.swap_horiz, 'Cambiar de Rol', _con.gotoRoles),
          const Spacer(),
          const Divider(),
          _drawerItem(Icons.power_settings_new, 'Cerrar Sesión', _con.logout, color: Colors.redAccent),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap, {Color color = Colors.black87}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
    );
  }

  void refresh() => setState(() {});
}