import 'dart:convert';
import 'dart:io';

import 'package:armatuparceh/src/provider/team_provider.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

import '../../../models/post.dart';
import '../../../provider/post_provider.dart';

class TeamCreateController {
  BuildContext? context;
  Function? refresh;
  TextEditingController titleController = new TextEditingController();
  TextEditingController contenidoController = new TextEditingController();

  User? user;
  SharedPref sharedPref = new SharedPref();

  TeamProvider _postProvider = new TeamProvider();

  // IMAGENES
  final ImagePicker picker = ImagePicker();
  File? imageFile1;


  ProgressDialog? _progressDialog;

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    _progressDialog = new ProgressDialog(context: context);
    user = User.fromJson(await sharedPref.read('user'));
    _postProvider.init(context, user!);
  }

  void createProduct() async {
    String title = titleController.text;
    String contenido = contenidoController.text;

    if (title.isEmpty || contenido.isEmpty ) {
      MySnackbar.show(context!, 'Debe ingresar todos los campos');
      return;
    }

    if (imageFile1 == null ) {
      MySnackbar.show(context!, 'Selecciona la imagenes');
      return;
    }

    Post post = new Post(
        title: title,
        contenido: contenido,
        image1: '',
        idUser: user!.id
    );
    List<File> images = [];
    images.add(imageFile1!);


    _progressDialog!.show(max: 100, msg: 'Espere un momento');
    Stream? stream = await _postProvider.createPost(post, images);
    stream?.listen((res) {
      _progressDialog?.close();

      ResponseApi responseApi = ResponseApi.fromJson(json.decode(res));
      MySnackbar.show(context!, responseApi.message!);

      if (responseApi.success!) {
        resetValues();
      }
    });

    print('Formulario Producto: ${post.toJson()}');
  }

  void createEquipo() async {
    String title = titleController.text;
    String contenido = contenidoController.text;

    if (title.isEmpty || contenido.isEmpty ) {
      MySnackbar.show(context!, 'Debe ingresar todos los campos');
      return;
    }

    if (imageFile1 == null ) {
      MySnackbar.show(context!, 'Selecciona la imagenes');
      return;
    }

    Post post = new Post(
        title: title,
        contenido: contenido,
        image1: '',
        idUser: user!.id
    );
    List<File> images = [];
    images.add(imageFile1!);


    _progressDialog!.show(max: 100, msg: 'Espere un momento');
    Stream? stream = await _postProvider.createPost(post, images);
    stream?.listen((res) {
      _progressDialog?.close();

      ResponseApi responseApi = ResponseApi.fromJson(json.decode(res));
      MySnackbar.show(context!, responseApi.message!);

      if (responseApi.success!) {
        resetValues();
      }
    });

    print('Formulario Producto: ${post.toJson()}');
  }



  void buttonCancelar() {
    Navigator.pushNamedAndRemoveUntil(
        context!, 'sell/orders/list', (route) => false);
  }

  Future selectImage(ImageSource imageSource, int numberFile) async {
    XFile? pickedFile = await picker.pickImage(source: imageSource);
    if (pickedFile != null) {
      if (numberFile == 1) {
        imageFile1 = File(pickedFile!.path);
      }
    }
    Navigator.pop(context!);
    refresh!();
  }

  void showAlertDialog(int numberFile) {
    Widget galleryButton = ElevatedButton(
        onPressed: () {
          selectImage(ImageSource.gallery, numberFile);
        },
        child: Text('GALERIA'));

    Widget cameraButton = ElevatedButton(
        onPressed: () {
          selectImage(ImageSource.camera, numberFile);
        },
        child: Text('CAMARA'));

    AlertDialog alertDialog = AlertDialog(
      title: Text('Selecciona tu imagen'),
      actions: [galleryButton, cameraButton],
    );

    showDialog(
        context: context!,
        builder: (BuildContext context) {
          return alertDialog;
        });
  }

  void resetValues() {
    titleController.text = '';
    contenidoController.text = '';
    imageFile1 = null;

    refresh!();
  }
}
