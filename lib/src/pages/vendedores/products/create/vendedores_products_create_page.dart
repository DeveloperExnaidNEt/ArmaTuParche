import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/pages/vendedores/products/create/vendedores_products_create_controller.dart';
import '../../../../utils/my_colors.dart';

class VendedoresProductsCreatePage extends StatefulWidget {
  VendedoresProductsCreatePage({Key? key}) : super(key: key);

  @override
  State<VendedoresProductsCreatePage> createState() => _VendedoresProductsCreatePageState();
}

class _VendedoresProductsCreatePageState extends State<VendedoresProductsCreatePage> {
  VendedoresProductsCreateController _con = VendedoresProductsCreateController();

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
      /// 🔥 APPBAR CON DEGRADÉ
      appBar: AppBar(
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
        title: const Text('CREAR NUEVA CANCHA', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFF080C0A),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            children: [
              _infoText(),
              const SizedBox(height: 20),
              _textFieldCustom(_con.nameController, 'Nombre de la Cancha', Icons.stadium, TextInputType.text),
              _textFieldCustom(_con.directionController, 'Dirección / Ubicación', Icons.location_on, TextInputType.streetAddress),
              _textFieldDescription(),
              _textFieldCustom(_con.priceController, 'Precio por Hora', Icons.monetization_on, TextInputType.number),

              const SizedBox(height: 25),
              _textLabel("FOTOS DE LA CANCHA (Mínimo 1)"),

              Container(
                height: 110,
                margin: const EdgeInsets.symmetric(vertical: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _cardImage(_con.imageFile1, 1),
                    _cardImage(_con.imageFile2, 2),
                    _cardImage(_con.imageFile3, 3),
                  ],
                ),
              ),

              _dropDownCategories(),
              const SizedBox(height: 100), // Espacio para el botón de abajo
            ],
          ),
        ),
      ),
      bottomSheet: _buttonCreate(), // Cambiado a bottomSheet para que siempre esté visible
    );
  }

  Widget _infoText() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: MyColors.primaryOpacityColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: MyColors.primaryOpacityColor.withOpacity(0.3))
      ),
      child: const Text(
        "Completa los detalles para que los jugadores puedan encontrar y reservar tu cancha fácilmente.",
        textAlign: TextAlign.center,
        style: TextStyle(color: Color.fromARGB(221, 253, 252, 252), fontStyle: FontStyle.italic),
      ),
    );
  }

  Widget _textLabel(String text) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: const EdgeInsets.only(left: 10, bottom: 5),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
    );
  }

  /// 🔥 BOTÓN DE CREACIÓN CON DEGRADÉ
  Widget _buttonCreate() {
    return Container(
      width: double.infinity,
      height: 80,
      color: Colors.white.withOpacity(0.9),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(colors: [Colors.green, MyColors.primaryOpacityColor]),
        ),
        child: ElevatedButton(
          onPressed: _con.createProduct,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          child: const Text('PUBLICAR CANCHA', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ),
    );
  }

  /// 🔥 TEXTFIELDS ESTILIZADOS
  Widget _textFieldCustom(TextEditingController controller, String hint, IconData icon, TextInputType type) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: MyColors.primaryOpacityColor.withOpacity(0.5)),
          boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 4)]
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: MyColors.primaryOpacityColor),
        ),
      ),
    );
  }

  Widget _textFieldDescription() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: MyColors.primaryOpacityColor.withOpacity(0.5)),
      ),
      child: TextField(
        controller: _con.descriptionController,
        maxLines: 3,
        maxLength: 255,
        decoration: InputDecoration(
          hintText: 'Detalles (Horarios, reglas, servicios...)',
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
          prefixIcon: Icon(Icons.description, color: MyColors.primaryOpacityColor),
        ),
      ),
    );
  }

  /// 🔥 CARDS DE IMAGEN CON BORDE NARANJA
  Widget _cardImage(File? imageFile, int numberFile) {
    return GestureDetector(
      onTap: () => _con.showAlertDialog(numberFile),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.26,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: MyColors.primaryOpacityColor, width: 2),
          color: Colors.white,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: imageFile != null
              ? Image.file(imageFile, fit: BoxFit.cover, height: 100)
              : const Image(image: AssetImage('assets/img/add_image.png'), height: 60),
        ),
      ),
    );
  }

  /// 🔥 SELECTOR DE CATEGORÍAS MEJORADO
  Widget _dropDownCategories() {
    final Map<int, String> staticCategories = {
      1: 'Baloncesto', 2: 'Billar', 3: 'Bolirana', 4: 'Boxeo', 5: 'Bolos',
      6: 'Fútbol 11', 7: 'Fútbol 5', 8: 'Fútbol 8', 9: 'Microfútbol',
      10: 'Pádel', 11: 'Paintball', 12: 'Patinaje', 13: 'Rana',
      14: 'Squash', 15: 'Tejo', 16: 'Tenis', 17: 'Tenis de mesa', 18: 'Voleibol',
    };

    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: MyColors.primaryOpacityColor, width: 2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          isExpanded: true,
          hint: const Text('Seleccionar deporte', style: TextStyle(color: Colors.grey)),
          value: _con.idCategory != null ? int.tryParse(_con.idCategory!) : null,
          items: staticCategories.entries.map((entry) {
            return DropdownMenuItem<int>(
              value: entry.key,
              child: Text(entry.value, style: const TextStyle(fontWeight: FontWeight.w500)),
            );
          }).toList(),
          onChanged: (int? option) {
            setState(() {
              if (option != null) _con.idCategory = option.toString();
            });
          },
        ),
      ),
    );
  }

  void refresh() => setState(() {});
}