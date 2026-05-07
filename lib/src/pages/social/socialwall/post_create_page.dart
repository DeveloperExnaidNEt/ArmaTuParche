import 'dart:io';

import 'package:armatuparceh/src/pages/social/socialwall/post_create_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/models/category.dart';

import '../../../utils/my_colors.dart';

class PostCreatePage extends StatefulWidget {
  PostCreatePage({Key? key}) : super(key: key);

  @override
  State<PostCreatePage> createState() =>
      _PostCreatePageState();
}

class _PostCreatePageState
    extends State<PostCreatePage> {
  PostCreateController _con =
  new PostCreateController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context, refresh);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Crear Nuevo PostPlay'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: MyColors.gradientColors, // Aplicar el gradiente
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 80),
              _textFieldName(),
              _textFieldDescription(),
              Container(
                height: 400,
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _cardImage(_con.imageFile1, 1),

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
      bottomNavigationBar: _buttonCreate(),
    );
  }

  Widget _buttonCreate() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 50, vertical: 30),
      child: Container(
        decoration: BoxDecoration(
          gradient: MyColors.gradientColors, // Aplica el gradiente
          borderRadius: BorderRadius.circular(30), // Asegura que el gradiente también tenga bordes redondeados
        ),
        child: ElevatedButton(
          onPressed: _con.createProduct,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent, // Deja el color de fondo transparente para que se vea el gradiente
            shadowColor: Colors.transparent, // Opcional, elimina la sombra
            padding: EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          child: Text('Crear PostPlay'),
        ),
      ),

    );
  }

  void refresh() {
    setState(() {});
  }

  Widget _textFieldName() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
          gradient: MyColors.gradientColors,
          borderRadius: BorderRadius.circular(30)),
      child: TextField(
        controller: _con.titleController,
        maxLength: 180,
        maxLines: 1,
        decoration: InputDecoration(
            hintText: 'Titulo del Post',
            border: InputBorder.none,
            contentPadding: EdgeInsets.all(15),
            hintStyle: TextStyle(color: MyColors.primaryColorDark),
            prefix: Icon(
              Icons.newspaper,
              color: MyColors.primaryColor,
            )),
      ),
    );
  }



  Widget _cardImage(File? imageFile, int numberFile) {
    return GestureDetector(
      onTap: () {
        _con.showAlertDialog(numberFile);
      },
      child: imageFile != null
          ? Card(
        elevation: 3.0,
        child: Container(
          height: 400,
          width: 320,
          child: Image.file(
            imageFile,
            fit: BoxFit.cover,
          ),
        ),
      )
          : Card(
        elevation: 3.0,
        child: Container(
          height: 140,
          width: MediaQuery.of(context).size.width * 0.26,
          child: Image(
            image: AssetImage('assets/img/add_image.png'),
          ),
        ),
      ),
    );
  }






  Widget _textFieldDescription() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
          gradient: MyColors.gradientColors,
          borderRadius: BorderRadius.circular(30)),
      child: TextField(
        controller: _con.contenidoController,
        maxLines: 4,
        maxLength: 455,
        decoration: InputDecoration(
            hintText: 'Contenido',
            border: InputBorder.none,
            contentPadding: EdgeInsets.all(15),
            hintStyle: TextStyle(color: MyColors.primaryColorDark),
            prefix: Icon(
              Icons.newspaper,
              color: MyColors.primaryColor,
            )),
      ),
    );
  }
}
