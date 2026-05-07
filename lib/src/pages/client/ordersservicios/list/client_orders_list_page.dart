import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:armatuparceh/src/models/order.dart';
import 'package:armatuparceh/src/pages/delivery/orders/list/delivery_orders_list_controller.dart';
import 'package:armatuparceh/src/pages/vendedores/orders/list/vendedores_order_list_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';

import '../../../../widgets/no_data_widget.dart';
import 'client_orders_list_controller.dart';

class ClientOrdersListPage extends StatefulWidget {
  const ClientOrdersListPage({Key? key}) : super(key: key);

  @override
  State<ClientOrdersListPage> createState() =>
      ClientOrdersListPageState();
}

class ClientOrdersListPageState extends State<ClientOrdersListPage> {
  ClientOrderListController _con = new ClientOrderListController();
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh, );
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _con.status.length,
      child: Scaffold(
        key: _con.key,
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(100),
            child: AppBar(
              title: Text('Estado de mis Pedidos'),
              //automaticallyImplyLeading: false,
              backgroundColor: MyColors.primaryColor,


              bottom: TabBar(
                  indicatorColor: MyColors.primaryColor,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey[400],
                  isScrollable: true,
                  tabs: List<Widget>.generate(_con.status.length, (index) {
                    return Tab(
                      child: Text(_con.status[index] ?? ''),
                    );
                  })),
            )),
        body: TabBarView(
          children: _con.status.map((String status) {

            return FutureBuilder(
              future: _con.getOrders(status),
              builder: (context, AsyncSnapshot<List<Order>> snapshot) {
                if (snapshot.hasData) {
                  if (snapshot.data!.length > 0) {
                    return ListView.builder(
                        padding:
                        EdgeInsets.symmetric(horizontal: 10, vertical: 20),

                        itemCount: snapshot.data?.length ?? 0,
                        itemBuilder: (_, index) {
                          return _cardOrder(snapshot.data![index]);
                        });
                  } else {
                    return NoDataWidget(
                      text: 'no hay Ordenes en la base de datos ',
                    );
                  }
                } else {
                  return NoDataWidget(
                    text: 'no hay Ordenes en la base de datos ',
                  );
                }
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _cardOrder(Order order) {
    return GestureDetector(
      onTap:(){
        _con.openBottomSheet(order);
      },
      child: Container(
        height: 160,
        margin: EdgeInsets.symmetric(horizontal: 20, vertical:5),
        child: Card(
          elevation: 3.0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15)
          ),
          child: Stack(
            children: [
              Positioned(
                child: Container(
                  height: 30,
                  width: MediaQuery.of(context).size.width * 1,
                  decoration: BoxDecoration(
                      color: MyColors.primaryColor
                  ),
                  child: Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: Text(
                      'Orden #${order.id}',
                      style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          fontFamily: 'NimbusSans'
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 50, left: 20,right: 20),
                child:Column(
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(vertical: 5),
                      child: Text(
                        'Fecha de Pedido : 2022-29-08',
                        style: TextStyle(
                            fontSize: 13
                        ),
                        maxLines: 1,
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(vertical: 5),
                      child: Text(
                        'Repartidor : ',
                        style: TextStyle(
                            fontSize: 13
                        ),
                        maxLines: 1,
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(vertical: 5),
                      child: Text(
                        'Entregar en :  ',
                        style: TextStyle(
                            fontSize: 13
                        ),
                        maxLines: 1,
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }


  void refresh() {
    setState(() {});
  }
}
