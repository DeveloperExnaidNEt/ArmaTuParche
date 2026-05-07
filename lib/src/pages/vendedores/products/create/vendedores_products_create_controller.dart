import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:armatuparceh/src/models/category.dart';
import 'package:armatuparceh/src/models/product.dart';
import 'package:armatuparceh/src/models/response_api.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/categories_provider.dart';
import 'package:armatuparceh/src/provider/products_provider.dart';
import 'package:armatuparceh/src/utils/my_snackbar.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

class VendedoresProductsCreateController {
  BuildContext? context;
  Function? refresh;
  TextEditingController nameController = new TextEditingController();
  TextEditingController directionController = new TextEditingController();
  TextEditingController descriptionController = new TextEditingController();
  MoneyMaskedTextController priceController = new MoneyMaskedTextController();

  CategoriesProvider _categoriesProvider = new CategoriesProvider();
  User? user;
  SharedPref sharedPref = new SharedPref();
  List<Category> categories = [];
  String? idCategory; // ALAMCENAR EL ID DE LA CATEGORIA SELCCIONADA

  ProductsProvider _productsProvider = new ProductsProvider();

  // IMAGENES
  final ImagePicker picker = ImagePicker();
  File? imageFile1;
  File? imageFile2;
  File? imageFile3;

  ProgressDialog? _progressDialog;

  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    _progressDialog = new ProgressDialog(context: context);
    user = User.fromJson(await sharedPref.read('user'));
    _categoriesProvider.init(context, user!);
    _productsProvider.init(context, user!);
    getCategories();
  }

  void createProduct() async {
    String name = nameController.text;
    String direction = directionController.text;
    String description = descriptionController.text;
    double price = priceController.numberValue;

    if (name.isEmpty || description.isEmpty || price == 0 || direction.isEmpty) {
      MySnackbar.show(context!, 'Debe ingresar todos los campos');
      return;
    }


    if (imageFile1 == null || imageFile2 == null || imageFile3 == null) {
      MySnackbar.show(context!, 'Selecciona las tres imagenes');
      return;
    }

    if (idCategory == null) {
      MySnackbar.show(context!, 'Selecciona la categoria del producto');
      return;
    }

    Product product = new Product(
        name: name,
        direction:direction,
        description: description,
        price: price,
        idCategory: int.parse(idCategory!),
        image1: '',
        image2: '',
        image3: '',
        id_user: user!.id );

    List<File> images = [];
    images.add(imageFile1!);
    images.add(imageFile2!);
    images.add(imageFile3!);

    _progressDialog!.show(max: 100, msg: 'Espere un momento');
    Stream? stream = await _productsProvider.create(product, images);
    stream?.listen((res) {
      _progressDialog?.close();

      ResponseApi responseApi = ResponseApi.fromJson(json.decode(res));
      MySnackbar.show(context!, responseApi.message!);

      if (responseApi.success!) {
        resetValues();
      }
    });

    print('Formulario Producto: ${product.toJson()}');
  }

  void getCategories() async {
    categories = (await _categoriesProvider.getAll()).cast<Category>();
    refresh!();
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
      } else if (numberFile == 2) {
        imageFile2 = File(pickedFile!.path);
      } else if (numberFile == 3) {
        imageFile3 = File(pickedFile!.path);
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
    nameController.text = '';
    descriptionController.text = '';
    priceController.text = '0.0';
    imageFile1 = null;
    imageFile2 = null;
    imageFile3 = null;
    idCategory = null;
    refresh!();
  }
}
