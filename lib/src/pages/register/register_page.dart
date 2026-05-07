import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/pages/register/register_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  RegisterController _con = RegisterController();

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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/img/fondoproducto.png"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black87, BlendMode.darken),
          ),
        ),
        child: Stack(
          children: [
            // Botón de atrás estilizado
            Positioned(top: 40, left: 10, child: _iconBack()),

            // Título de la pantalla
            Positioned(top: 55, left: 60, child: _textRegisterTitle()),

            Container(
              width: double.infinity,
              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.12),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    _imageUser(),
                    const SizedBox(height: 25),
                    _textFieldCustom(_con.nameController, 'Nombre', Icons.person),
                    _textFieldCustom(_con.lastnameController, 'Apellido', Icons.person_outline),
                    _textFieldCustom(_con.emailController, 'Correo electrónico', Icons.email, type: TextInputType.emailAddress),
                    _textFieldCustom(_con.phoneController, 'Teléfono', Icons.phone, type: TextInputType.phone),
                    _textFieldCustom(_con.passwordController, 'Contraseña', Icons.lock, isPassword: true),
                    _textFieldCustom(_con.confirmPassswordController, 'Confirmar Contraseña', Icons.lock_outline, isPassword: true),
                    const SizedBox(height: 20),
                    _buttonRegister(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 🔥 FOTO DE PERFIL CON AURA NARANJA
  Widget _imageUser() {
    return GestureDetector(
      onTap: _con.showAlertDialog,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: [Colors.green, Colors.orange]),
        ),
        child: CircleAvatar(
          backgroundImage: _con.imageFile != null
              ? FileImage(_con.imageFile!)
              : const AssetImage('assets/img/user_profile_2.png') as ImageProvider,
          radius: 65,
          backgroundColor: Colors.black54,
        ),
      ),
    );
  }

  Widget _textRegisterTitle() {
    return const Text(
      'ÚNETE AL PARCHE',
      style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
          letterSpacing: 1.5,
          fontFamily: 'NimbusSans'),
    );
  }

  /// 🔥 TEXTFIELDS CON EFECTO GLASSMORPISM
  Widget _textFieldCustom(TextEditingController controller, String hint, IconData icon, {TextInputType type = TextInputType.text, bool isPassword = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 6),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white24)
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        obscureText: isPassword,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
          hintStyle: const TextStyle(color: Colors.white38),
          prefixIcon: Icon(icon, color: Colors.orange, size: 22),
        ),
      ),
    );
  }

  /// 🔥 BOTÓN DE REGISTRO CON DEGRADÉ
  Widget _buttonRegister() {
    return Container(
      width: double.infinity,
      height: 55,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(colors: [Color(0xFF81C784), Colors.orange]),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
          ]
      ),
      child: ElevatedButton(
        onPressed: _con.register,
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))
        ),
        child: const Text(
          'CREAR MI CUENTA',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  Widget _iconBack() {
    return IconButton(
        onPressed: _con.back,
        icon: const Icon(Icons.arrow_back_ios, color: Colors.orangeAccent, size: 28));
  }

  void refresh() => setState(() {});
}