import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:armatuparceh/src/models/product.dart';

import '../../../../utils/my_colors.dart';
import 'client_products_detail_controller.dart';

class ClientProductsDetailPage extends StatefulWidget {
  Product product;
  String? selectedDate;
  String? selectedTime;

  ClientProductsDetailPage({
    Key? key,
    required this.product,
    this.selectedDate,
    this.selectedTime,
  }) : super(key: key);

  @override
  _ClientProductsDetailPageState createState() =>
      _ClientProductsDetailPageState();
}

class _ClientProductsDetailPageState extends State<ClientProductsDetailPage> {
  ClientProductsDetailController _con = ClientProductsDetailController();

  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh, widget.product);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.product == null) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }

    _con.init(context, refresh, widget.product);

    return Material(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.9,
        child: SingleChildScrollView(
          child: Column(
            children: [
              _imageSlideshow(),
              _textDate(),
              _textName(),
              _textDescription(),
              _futboltipo(),
              _addOrRemoveItem(),
              _buttonShoppingBag(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imageSlideshow() {
    return SafeArea(
      child: Stack(
        children: [
          ImageSlideshow(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.3,
            initialPage: 0,
            indicatorColor: MyColors.primaryColor,
            indicatorBackgroundColor: Colors.grey,
            children: [
              FadeInImage(
                image: NetworkImage(widget.product?.image2 ?? ''),
                fit: BoxFit.cover,
                fadeInDuration: Duration(milliseconds: 50),
                placeholder: AssetImage('assets/img/no-image.png'),
              ),
              FadeInImage(
                image: NetworkImage(widget.product?.image2 ?? ''),
                fit: BoxFit.cover,
                fadeInDuration: Duration(milliseconds: 50),
                placeholder: AssetImage('assets/img/no-image.png'),
              ),
              FadeInImage(
                image: NetworkImage(widget.product?.image3 ?? ''),
                fit: BoxFit.cover,
                fadeInDuration: Duration(milliseconds: 50),
                placeholder: AssetImage('assets/img/no-image.png'),
              ),
            ],
            onPageChanged: (value) {
              print('Page changed: $value');
            },
            autoPlayInterval: 5000,
          ),
          Positioned(
            left: 5,
            top: 10,
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.arrow_back_ios,
                color: MyColors.primaryColor,
                size: 35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _textDescription() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.only(right: 30, left: 30, top: 5),
      child: Text(
        widget.product?.description ?? 'Descripción no disponible',
        style: TextStyle(fontSize: 13, color: Colors.grey),
      ),
    );
  }

  Widget _textDate() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.only(right: 30, left: 30, top: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fecha y Hora Seleccionadas:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            'Fecha: ${widget.selectedDate ?? 'No disponible'} - Hora: ${widget.selectedTime ?? 'No disponible'}',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _textName() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.only(right: 30, left: 30, top: 30),
      child: Text(
        widget.product?.name ?? 'Nombre no disponible',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  String getCategoryText(int? idCategory) {
    switch (idCategory) {
      case 1:
        return ' 5';
      case 2:
        return ' 7';
      case 3:
        return ' 11';
      default:
        return 'Categoría desconocida';
    }
  }

  Widget _futboltipo() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 17),
      child: Row(
        children: [
          Text(
            'Futbol :',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          Spacer(),
          Container(
            margin: EdgeInsets.only(right: 50),
            child: Text(
              '${getCategoryText(widget.product?.idCategory) ?? "Desconocido"} personas',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }

  Widget _addOrRemoveItem() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 17),
      child: Row(
        children: [
          Text(
            ' Precio:',
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.grey),
          ),
          Spacer(),
          Container(
            margin: EdgeInsets.only(right: 50),
            child: Text(
              '\$ ${widget.product?.price ?? 0} X hora',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }

  Widget _buttonShoppingBag() {
    return Container(
      margin: EdgeInsets.only(left: 30, right: 30),
      child: ElevatedButton(
        onPressed: () {
          _con.addToBag(context, widget.selectedDate, widget.selectedTime);
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: MyColors.primaryColor,
            padding: EdgeInsets.symmetric(vertical: 5),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12))),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 50,
                alignment: Alignment.center,
                child: Text(
                  'Reservar Cancha',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                margin: EdgeInsets.only(left: 30),
                height: 50,
                child: Image.asset('assets/img/reserva.png'),
              ),
            )
          ],
        ),
      ),
    );
  }


  void refresh() {
    setState(() {});
  }
}
