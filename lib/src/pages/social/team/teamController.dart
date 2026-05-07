import 'package:armatuparceh/src/models/Team.dart';
import 'package:armatuparceh/src/models/myteam.dart';
import 'package:armatuparceh/src/provider/post_provider.dart';
import 'package:armatuparceh/src/provider/team_provider.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/pages/vendedores/orders/detail/restaurant_orders_detail_page.dart';
import 'package:armatuparceh/src/provider/orders_provider.dart';
import 'package:armatuparceh/src/utils/shared_pref.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

import '../../../models/coment.dart';
import '../../../models/join_team.dart';
import '../../../models/miembro.dart';
import '../../../models/post.dart';
import '../../../models/user.dart';
import '../../../utils/my_snackbar.dart';


class TeamController {
  BuildContext? context;
  SharedPref _sharedPref = new SharedPref();
  GlobalKey<ScaffoldState> key = new GlobalKey<ScaffoldState>();

  Function? refresh;
  bool? isUpdate;
  User? user;

  List<String> status =['LISTADO DE EQUIPOS'];
  TeamProvider _teamProvider = new TeamProvider();
  ProgressDialog? _progressDialog;

  List<TeamMember> members = [];


  Future init(BuildContext context, Function refresh) async {
    this.context = context;
    this.refresh = refresh;
    user = User.fromJson(await _sharedPref.read('user'));
    _teamProvider.init(context, user!);
    _progressDialog = ProgressDialog(context: context);
    refresh();
  }
  Future<List<Post>> getPost() async {
    return await _teamProvider.getPosts();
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
  Future<List<Team>> getTeams() async {
    return await _teamProvider.getTeams();
  }
  void gotoPostCreate() {
    Navigator.pushNamed(context!, 'page/team/create');
  }

  void gotoRoles() {
    Navigator.pushNamedAndRemoveUntil(context!, 'roles', (route) => false);
  }


  // CAMBIO 1: Agregamos Future<void>
  Future<void> joinTeam(int postId) async {
    _progressDialog!.show(msg: 'Uniéndote al equipo...');

    bool success = await _teamProvider.joinTeam(
      postId,
      int.parse(user!.id!),
    );

    _progressDialog!.close();

    if (success) {
      MySnackbar.show(context!, 'Te uniste al equipo');
      if (refresh != null) refresh!(); // Verificación de seguridad
    } else {
      MySnackbar.show(context!, 'Error al unirse al equipo');
    }
  }

// CAMBIO 2: Asegúrate de que loadMembers esté así (ya lo tienes casi listo)
  Future<void> loadMembers(int equipoId) async {
    try {
      // Limpiamos antes para asegurar frescura
      this.members = [];

      final res = await _teamProvider.getMembers(equipoId);

      this.members = res;

      print('✅ EXITO: Se cargaron ${this.members.length} miembros');

      if (refresh != null) refresh!();
    } catch (e) {
      print('❌ Error en loadMembers Controller: $e');
    }
  }
  Future<List<Myteam>> getCommentsForPost(String postId) async {
    List<Myteam> myteamList = await _teamProvider.getComments(postId);
    refresh?.call();
    return myteamList;
  }



  Future<List<Myteam>> getMyTeam(int postId, dynamic post) async {
    List<Myteam> comments = await _teamProvider.getTeam(post.id!);
    post.comments = comments;
    refresh?.call(); // Llamar a refresh si no es null
    return comments; // Retornar la lista de comentarios
  }

  void createComment(Post post, String newComment) {}



}
