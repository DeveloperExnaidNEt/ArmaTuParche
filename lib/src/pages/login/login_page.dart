import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/pages/login/login_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  LoginController _con = LoginController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _con.init(context);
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
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken), // Filtro para resaltar los textos
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _logoApp(),
              _textLogin(),
              const SizedBox(height: 30),
              _textFieldEmail(),
              _textFieldPassword(),
              _buttonLogin(),
              _textDontHaveAccount(),
              const SizedBox(height: 50), // Espacio final
            ],
          ),
        ),
      ),
    );
  }

  Widget _logoApp() {
    return Container(
      margin: EdgeInsets.only(
          top: MediaQuery.of(context).size.height * 0.15,
          bottom: 20
      ),
      child: Image.asset(
        'assets/img/logo.png',
        width: 180,
        height: 180,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _textLogin() {
    return const Text(
      'BIENVENIDO PARCERO',
      style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 22,
          letterSpacing: 2,
          fontFamily: 'NimbusSans'),
    );
  }

  /// 🔥 INPUT DE EMAIL ESTILIZADO
  Widget _textFieldEmail() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1), // Transparencia elegante
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white30)
      ),
      child: TextField(
        controller: _con.emailController,
        keyboardType: TextInputType.emailAddress,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          hintText: 'Correo electrónico',
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(15),
          hintStyle: TextStyle(color: Colors.white54),
          prefixIcon: Icon(Icons.email, color: Colors.orange),
        ),
      ),
    );
  }

  /// 🔥 INPUT DE PASSWORD ESTILIZADO
  Widget _textFieldPassword() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white30)
      ),
      child: TextField(
        controller: _con.passwordController,
        obscureText: true,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          hintText: 'Contraseña',
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(15),
          hintStyle: TextStyle(color: Colors.white54),
          prefixIcon: Icon(Icons.lock, color: Colors.orange),
        ),
      ),
    );
  }

  /// 🔥 BOTÓN LOGIN CON DEGRADÉ
  Widget _buttonLogin() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 35),
      height: 55,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xFF81C784), Color(0xFFFFB74D)],
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5)
            )
          ]
      ),
      child: ElevatedButton(
        onPressed: _con.login,
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/img/correo.png', width: 25, height: 25),
            const SizedBox(width: 15),
            const Text(
              'INGRESAR AL PARCHE',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textDontHaveAccount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '¿Aún no tienes cuenta?',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(width: 7),
        GestureDetector(
          onTap: _con.goToRegisterPage,
          child: const Text(
            'Regístrate',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.orangeAccent,
                fontSize: 15
            ),
          ),
        ),
      ],
    );
  }
}