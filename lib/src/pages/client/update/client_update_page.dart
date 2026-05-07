import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import 'client_update_controller.dart';

class ClienUpdatePage extends StatefulWidget {
  const ClienUpdatePage({Key? key}) : super(key: key);

  @override
  _ClienUpdatePageState createState() => _ClienUpdatePageState();
}

class _ClienUpdatePageState extends State<ClienUpdatePage> {
  ClientUpdateController _con = ClientUpdateController();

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
      /// 🔥 APPBAR CON IDENTIDAD
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF81C784), Color(0xFFFFB74D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text('MI PERFIL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, fontFamily: 'NimbusSans')),
        centerTitle: true,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/img/fondoproducto.png"),
            fit: BoxFit.cover,
            opacity: 0.3,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _imageUser(),
              const SizedBox(height: 10),
              const Text("Toca la imagen para cambiarla", style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),

              const SizedBox(height: 40),

              _textFieldCustom(_con.nameController, 'Nombre', Icons.person),
              _textFieldCustom(_con.lastnameController, 'Apellido', Icons.person_outline),
              _textFieldCustom(_con.phoneController, 'Teléfono', Icons.phone, type: TextInputType.phone),

              const SizedBox(height: 30),
              _buttonUpdate(),
              _buttonCancel(),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔥 FOTO DE PERFIL CON BORDE NARANJA
  Widget _imageUser() {
    return GestureDetector(
      onTap: _con.showAlertDialog,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.orange, width: 3),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))]
        ),
        child: CircleAvatar(
          radius: 70,
          backgroundColor: Colors.white,
          backgroundImage: (_con.user?.image != null)
              ? NetworkImage(_con.user!.image!) as ImageProvider
              : const AssetImage('assets/img/no-image.png'),
        ),
      ),
    );
  }

  /// 🔥 TEXTFIELDS ESTILIZADOS
  Widget _textFieldCustom(TextEditingController controller, String hint, IconData icon, {TextInputType type = TextInputType.text}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.orange.withOpacity(0.4)),
          boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 5)]
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
          prefixIcon: Icon(icon, color: Colors.orange),
        ),
      ),
    );
  }

  /// 🔥 BOTÓN ACTUALIZAR (Verde a Naranja)
  Widget _buttonUpdate() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(colors: [Color(0xFF81C784), Colors.orange]),
          boxShadow: [BoxShadow(color: Colors.orange.withOpacity(0.3), blurRadius: 8, offset: Offset(0, 4))]
      ),
      child: ElevatedButton(
        onPressed: _con.isEnable ? _con.update : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: const Text('ACTUALIZAR DATOS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }

  /// 🔥 BOTÓN CANCELAR (Gris/Negro Sutil)
  Widget _buttonCancel() {
    return Container(
      width: double.infinity,
      child: TextButton(
        onPressed: _con.buttonCancelar,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        child: const Text('CANCELAR', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
      ),
    );
  }

  void refresh() => setState(() {});
}