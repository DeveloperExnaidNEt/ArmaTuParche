import 'dart:io';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/users_provider.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

class ClientUpdateController {
  BuildContext? context;
  TextEditingController nameController = new TextEditingController();
  TextEditingController lastnameController = new TextEditingController();
  TextEditingController phoneController = new TextEditingController();

  UsersProvider usersProvider = new UsersProvider();

  final ImagePicker picker = ImagePicker();
  File? imageFile;
  Function? refresh;

  ProgressDialog? _progressDialog;

  User? user;
  SharedPref _sharedPref = new SharedPref();

  bool isEnable = true;

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh;

    _progressDialog = ProgressDialog(context: context);
    user = User.fromJson(await _sharedPref.read('user'));
    usersProvider.init(context, sessionUser: user);

    nameController.text = user!.name!;
    lastnameController.text = user!.lastname!;
    phoneController.text = user!.phone!;
    refresh();
  }

  void update() async {
    String name = nameController.text;
    String lastname = lastnameController.text;
    String phone = phoneController.text.trim();

    if (name.isEmpty || lastname.isEmpty || phone.isEmpty) {
      MySnackbar.show(context!, 'Debes ingresar todos los campos');
      return;
    }

    _progressDialog!.show(max: 100, msg: 'Por favor espere un momento....');
    isEnable = false;

    User myUser = new User(
        id: user!.id,
        name: name,
        lastname: lastname,
        phone: phone,
        image: user!.image);

    Stream? stream = await usersProvider.update(myUser, imageFile!);
    stream!.listen((res) async {
      _progressDialog!.close();
      //ResponseApi responseApi = await usersProvider.create(user);
      ResponseApi responseApi = ResponseApi.fromJson(json.decode(res));

      if (responseApi.success!) {
        user = await usersProvider.getById(myUser.id!);
        _sharedPref.save('user', user!.toJson());
        Navigator.pushNamedAndRemoveUntil(
            context!, "client/products/list", (route) => false);
      } else {
        isEnable = true;
      }
    });
  }

  Future selectImage(ImageSource imageSource) async {
    XFile? pickedFile = await picker.pickImage(source: imageSource);
    if (pickedFile != null) {
      imageFile = File(pickedFile!.path);
    }
    Navigator.pop(context!);
    refresh!();
  }

  void showAlertDialog() {
    Widget galleryButton = ElevatedButton(
        onPressed: () {
          selectImage(ImageSource.gallery);
        },
        child: Text('GALERIA'));

    Widget cameraButton = ElevatedButton(
        onPressed: () {
          selectImage(ImageSource.camera);
        },
        child: Text('CAMARA'));

    AlertDialog alertDialog = AlertDialog(
      title: Text('Selecciona tu imagen '),
      actions: [galleryButton, cameraButton],
    );

    showDialog(
        context: context!,
        builder: (BuildContext context) {
          return alertDialog;
        });
  }

  void back() {
    Navigator.pop(context!);
  }

  void buttonCancelar() {
    Navigator.pushNamedAndRemoveUntil(
        context!, 'client/products/list', (route) => false);
  }
}
