import 'package:armatuparceh/src/provider/post_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/pages/vendedores/orders/detail/restaurant_orders_detail_page.dart';
import 'package:armatuparceh/src/provider/orders_provider.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

import '../../../models/coment.dart';
import '../../../models/post.dart';
import '../../../models/user.dart';
import '../../../utils/my_snackbar.dart';


class PostController {
  BuildContext? context;
  SharedPref _sharedPref = new SharedPref();
  GlobalKey<ScaffoldState> key = new GlobalKey<ScaffoldState>();

  Function? refresh;
  bool? isUpdate;
  User? user;

  List<String> status =['MURO SOCIAL ARMA TU PARCHE '];
  PostProvider _postProvider = new PostProvider();
  ProgressDialog? _progressDialog;


  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    user = User.fromJson(await _sharedPref.read('user'));
    _postProvider.init(context, user!);
    _progressDialog = ProgressDialog(context: context);
    refresh();
  }
  Future<List<Post>> getPost() async {
    return await _postProvider.getPosts();
  }
  void openBottomSheet(Post order) async {/*
    isUpdate = await showMaterialModalBottomSheet(
        context: context!,
        builder: (context)=> ClientOrdersDetailPage(order: order)
    );
    if (isUpdate!){
      refresh!();
    }*/
  }

  void logout() {
    _sharedPref.logout(context!, user!.id!);
  }

  void openDrawer() {
    key.currentState!.openDrawer();
  }

  void gotoCategoryCreate() {
    Navigator.pushNamed(context!, 'sell/categories/create');
  }

  void gotoPostCreate() {
    Navigator.pushNamed(context!, 'page/socialwall/create');
  }

  void gotoRoles() {
    Navigator.pushNamedAndRemoveUntil(context!, 'roles', (route) => false);
  }


  void createComment(Post post, String commentText) async {
    if (commentText.isEmpty) {
      MySnackbar.show(context!, 'El comentario no puede estar vacío');
      return;
    }

    Comment comment = Comment(
      commentText: commentText,
      postId: post!.id!,
      userId: user!.id!, createdAt: '', userName: '', userImage: '',
    );

    _progressDialog!.show(max: 100, msg: 'Enviando comentario...');
    bool success = await _postProvider.createComment(comment);
    _progressDialog!.close();

    if (success) {
      MySnackbar.show(context!, 'Comentario agregado con éxito');
      refresh!(); // Refresca la vista
    } else {
      MySnackbar.show(context!, 'Error al agregar el comentario');
    }
  }

  Future<List<Comment>> getCommentsForPost(Post post) async {
    List<Comment> comments = await _postProvider.getComments(post.id!);
    post.comments = comments;
    refresh?.call(); // Llamar a refresh si no es null
    return comments; // Retornar la lista de comentarios
  }



}
