import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/pages/login/login_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';

class LoginPageOptions extends StatefulWidget {
  const LoginPageOptions({Key? key}) : super(key: key);

  @override
  _LoginPageOptionsState createState() => _LoginPageOptionsState();
}

class _LoginPageOptionsState extends State<LoginPageOptions> {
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
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 100),
            _logoApp(),
            const Spacer(), // Empuja el contenido hacia abajo para un look moderno
            _textWelcome(),
            const SizedBox(height: 30),
            _buttonLoginEmail(),
            _buttonLoginGoogle(),
            const SizedBox(height: 20),
            _textDontHaveAccount(),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _logoApp() {
    return Column(
      children: [
        Image.asset(
          'assets/img/logo.png',
          width: 200,
          height: 200,
          fit: BoxFit.contain,
        ),
        const Text(
          'ARMA TU PARCE',
          style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
              fontFamily: 'NimbusSans'
          ),
        ),
      ],
    );
  }

  Widget _textWelcome() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: Text(
        'La mejor forma de organizar tus partidos y parches deportivos.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white70, fontSize: 16),
      ),
    );
  }

  /// 🔥 BOTÓN INICIAR SESIÓN CON CORREO (DEGRADÉ)
  Widget _buttonLoginEmail() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
      height: 55,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(colors: [Color(0xFF81C784), Color(0xFFFFB74D)]),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 4))]
      ),
      child: ElevatedButton(
        onPressed: _con.goToLogin,
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/img/correo.png', width: 25, height: 25, color: Colors.white),
            const SizedBox(width: 15),
            const Text(
              'Ingresar con Correo',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 BOTÓN GOOGLE (ESTILO WHITE/CLEAN)
  Widget _buttonLoginGoogle() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
      height: 55,
      child: ElevatedButton(
        onPressed: _con.goToLoginGoogle,
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/img/google.png', width: 25, height: 25),
            const SizedBox(width: 15),
            const Text(
              'Continuar con Google',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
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
        const Text('¿No tienes cuenta?', style: TextStyle(color: Colors.white54)),
        const SizedBox(width: 7),
        GestureDetector(
          onTap: _con.goToRegisterPage,
          child: const Text(
            'Regístrate',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orangeAccent, fontSize: 15),
          ),
        ),
      ],
    );
  }
}