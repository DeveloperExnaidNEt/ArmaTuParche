import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/models/order.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import '../../../../widgets/no_data_widget.dart';
import 'client_orders_list_controller.dart';

class ClientOrdersListPage extends StatefulWidget {
  const ClientOrdersListPage({Key? key}) : super(key: key);

  @override
  State<ClientOrdersListPage> createState() => ClientOrdersListPageState();
}

class ClientOrdersListPageState extends State<ClientOrdersListPage> {
  ClientOrderListController _con = ClientOrderListController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_con.user == null) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.orange)),
      );
    }
    return DefaultTabController(
      length: _con.status.length,
      child: Scaffold(
        key: _con.key,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: AppBar(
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
            ),
            title: const Text('MIS RESERVAES',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, fontFamily: 'NimbusSans')
            ),
            centerTitle: true,
            bottom: TabBar(
              indicatorColor: Colors.white,
              indicatorWeight: 4,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.6),
              isScrollable: true,
              tabs: List<Widget>.generate(_con.status.length, (index) {
                return Tab(child: Text(_con.status[index].toUpperCase()));
              }),
            ),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/img/fondoproducto.png"),
              fit: BoxFit.cover,
              opacity: 0.2,
            ),
          ),
          child: TabBarView(
            key: ValueKey(_con.user?.id ?? 'loading'),
            children: _con.status.map((String statusName) {
              return FutureBuilder(
                future: _con.getOrders(statusName),
                builder: (context, AsyncSnapshot<List<Order>> snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data!.isNotEmpty) {
                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                        itemCount: snapshot.data!.length,
                        itemBuilder: (_, index) => _cardOrder(snapshot.data![index]),
                      );
                    } else {
                      return NoDataWidget(text: 'No hay reservas: $statusName');
                    }
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error al cargar datos'));
                  } else {
                    return const Center(child: CircularProgressIndicator(color: Colors.orange));
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  /// 🔥 CARD DE RESERVA ESTILO "TICKET DE PARCE"
  Widget _cardOrder(Order order) {
    return GestureDetector(
      onTap: () => _con.openBottomSheet(order),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(15),
          border: const Border(
            left: BorderSide(color: Colors.green, width: 8), // Acento verde para el cliente
          ),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
          ],
        ),
        child: Column(
          children: [
            // Cabecera de la Card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: const BorderRadius.only(topRight: Radius.circular(15)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('RESERVA #${order.id}',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 13)
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(order.status ?? '',
                        style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 10)
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  _rowInfo(Icons.sports_soccer, 'Cancha:', order.products?.first.name ?? 'Sin nombre'),
                  const SizedBox(height: 8),
                  _rowInfo(Icons.calendar_today, 'Día:', order.diareserva ?? 'No definido'),
                  const SizedBox(height: 8),
                  _rowInfo(Icons.access_time, 'Hora:', order.horainicioreserva ?? 'No definida'),
                  const SizedBox(height: 8),
                  _rowInfo(Icons.location_on, 'Ubicación:', order.products?.first.direction ?? 'Ver detalles'),
                ],
              ),
            ),

            const Divider(height: 1),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text('TOCA PARA VER DETALLES',
                  style: TextStyle(color: Colors.grey[400], fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.1)
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _rowInfo(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.orange),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(width: 5),
        Expanded(
          child: Text(value,
              style: const TextStyle(color: Colors.black87, fontSize: 13),
              overflow: TextOverflow.ellipsis
          ),
        ),
      ],
    );
  }

  void refresh() => setState(() {});
}