import 'dart:async';
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:armatuparceh/src/models/user.dart';
import 'package:armatuparceh/src/provider/users_provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;

import '../models/user2.dart';

class PushNotificationsProvider {
  AndroidNotificationChannel? channel;
  FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin;

  void initNotifications() async {
    channel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description:
        'This channel is used for important notifications.', // description
    importance: Importance.high,
  );

  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    
  await flutterLocalNotificationsPlugin
      ?.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel!);

  await FirebaseMessaging.instance
      .setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  }

  void onMessageListener(){

    // recibir notificaciones en segundo plano 
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage message) {
      if (message != null) {
        print('NUEVA NOTIFICACION: $message');
      }
    } as FutureOr Function(RemoteMessage? value));


    // recibir notificaciones en primer plano 
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification notification = message.notification!;
      AndroidNotification? android = message.notification!.android;
      if (notification != null && android != null && !kIsWeb ) {
        flutterLocalNotificationsPlugin!.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              channel!.id,
              channel!.name,
              icon: 'launch_background',
            ),
          ),
        );

      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('A new onMessageOpenedApp event was published!');
     
    });
  
  }

  void saveToken(User user, BuildContext context) async {
    String? token = await FirebaseMessaging.instance.getToken();
    UsersProvider usersProvider = new UsersProvider();
    usersProvider.init(context, sessionUser: user);
    usersProvider.updateNotificationToken(user.id!, token!);
  }

  void saveTokenGoogle(User2 user, BuildContext context) async {
    String? token = await FirebaseMessaging.instance.getToken();
    UsersProvider usersProvider = new UsersProvider();
    usersProvider.updateNotificationToken(user.id!, token!);
  }

  Future<void> sendMessage(String to, Map<String, dynamic> data, String title, String body) async {
    Uri uri = Uri.https('fcm.googleapis.com', '/fcm/send');

    await http.post(
      uri,
      headers: <String, String>{
        'Content-type': 'application/json',
        'Authorization': 'key=AAAAi1-SYqY:APA91bFVII6EmlkE4K4YR-ekTpw6dC_0N7vtLxTCEvP5TTiLtgp2jDizk4cNPAApNlV_6BxTy7_NrwJm8wTITne3QOFwvmlOWrvRp7fOnYimc5zbz52ZGv4-BEiwR6_YZVHQoNB-ePwo'
        
      },
      body: jsonEncode(
        <String, dynamic> {
          'notification': <String,dynamic> {
            'body': body,
            'title': title
          },
          'priority': 'high',
          'ttl': '4500s',
          'data':data,
          'to': to
        }
      )

    );
  }

  Future<void> sendMessageMultiple(List<String> toList, Map<String, dynamic> data, String title, String body) async {
    Uri uri = Uri.https('fcm.googleapis.com', '/fcm/send');

    await http.post(
      uri,
      headers: <String, String>{
        'Content-type': 'application/json',
        'Authorization': 'key=AAAAi1-SYqY:APA91bFVII6EmlkE4K4YR-ekTpw6dC_0N7vtLxTCEvP5TTiLtgp2jDizk4cNPAApNlV_6BxTy7_NrwJm8wTITne3QOFwvmlOWrvRp7fOnYimc5zbz52ZGv4-BEiwR6_YZVHQoNB-ePwo'
        
      },
      body: jsonEncode(
        <String, dynamic> {
          'notification': <String,dynamic> {
            'body': body,
            'title': title
          },
          'priority': 'high',
          'ttl': '4500s',
          'data':data,
          'registration_ids': toList
        }
      )

    );
  }
}