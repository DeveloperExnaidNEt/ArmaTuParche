import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:armatuparceh/src/pages/login/login_controller.dart';
import 'package:armatuparceh/src/utils/my_colors.dart';
import 'package:lottie/lottie.dart';

import 'login_controller_google.dart';

class LoginPageGoogle extends StatefulWidget {
  const LoginPageGoogle({Key? key}) : super(key: key);


  @override
  _LoginPageGoogleState createState() => _LoginPageGoogleState();
}

class _LoginPageGoogleState extends State<LoginPageGoogle> {
  LoginControllerGoogle _con = new LoginControllerGoogle();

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
        backgroundColor: Colors.black,
        body: Container(
          height: 800,
      width: double.infinity,
      child: Stack(
        children: [
          Container(
            decoration: new BoxDecoration(
              image: new DecorationImage(image: new AssetImage("assets/img/fondoproducto.jpg"), fit: BoxFit.cover,),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [

                  _lottieAnimation(),
                  _buttonLogin(),
                  _textDontHaveAccount()
                ],
              ),
            ),
          ),

        ],
      ),


    ));
  }


  Widget _textLogin() {
    return Text(
      'LOGIN',
      style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 22,
          fontFamily: 'NimbusSans'),
    );
  }

  Widget _textDontHaveAccount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿No tienes cuenta?',
          style: TextStyle(color:Colors.white38),
        ),
        SizedBox(width: 7),
        GestureDetector(
          onTap: _con.goToRegisterPage,
          child: Text(
            'Registrate',
            style: TextStyle(
                fontWeight: FontWeight.bold, color: MyColors.primaryColorDark),
          ),
        ),
      ],
    );
  }

  Widget _buttonLogin() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 50, vertical: 30),
      child: ElevatedButton(
        onPressed: () async {
          // Aquí llamamos a la función signInWithGoogle() del controlador _con
          await _con.signInWithGoogle(context!); // Pasamos el contexto actual al controlador
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/img/google.png', // Ruta de la imagen de Google
              width: 24, // Tamaño de la imagen
              height: 24,
            ),
            SizedBox(width: 10), // Espacio entre la imagen y el texto
            Text(
              'Iniciar sesión con Google',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: MyColors.primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }


  Widget _textFieldPassword() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 50, vertical: 5),
      decoration: BoxDecoration(
          color: MyColors.primaryOpacityColor,
          borderRadius: BorderRadius.circular(30)),
      child: TextField(
        controller: _con.passwordController,
        obscureText: true,
        decoration: InputDecoration(
            hintText: 'Contraseña',
            border: InputBorder.none,
            contentPadding: EdgeInsets.all(15),
            hintStyle: TextStyle(color: Colors.white38),
            prefixIcon: Icon(
              Icons.lock,
              color: MyColors.primaryColorDark,
            )),
      ),
    );
  }

  Widget _textFieldEmail() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 50, vertical: 5),
      decoration: BoxDecoration(
          color: MyColors.primaryOpacityColor,
          borderRadius: BorderRadius.circular(30)),
      child: TextField(
        controller: _con.emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
            hintText: 'Correo electronico',
            border: InputBorder.none,
            contentPadding: EdgeInsets.all(15),
            hintStyle: TextStyle(color: Colors.white38),
            prefixIcon: Icon(
              Icons.email,
              color: MyColors.primaryColorDark,
            )),
      ),
    );
  }

  Widget _circleLogin() {
    return Container(
      width: 220,
      height: 210,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: MyColors.primaryColor),
    );
  }

  Widget _lottieAnimation() {
    return Container(
      margin: EdgeInsets.only(
          top: 185, bottom: MediaQuery.of(context).size.height * 0.1),
      child: FadeInImage(
          placeholder: AssetImage('assets/img/logo_login.png'),
          image: AssetImage('assets/img/logo_login.png'),
          width: 240, height: 240,
          fit: BoxFit.cover),

    );
  }
}
