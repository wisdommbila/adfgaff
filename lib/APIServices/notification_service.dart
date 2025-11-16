import 'dart:io';
import 'dart:ui';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';


class NotificationService {
  static final _firebaseMessaging = FirebaseMessaging.instance;
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

// initialise the plugin. app_icon needs to be a added as a drawable resource to the Android head project
  static AndroidInitializationSettings initializationSettingsAndroid =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  static initNotification() async {
    final InitializationSettings initializationSettings =
    InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
    );


  }

  static Future init() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: false,
      criticalAlert: true,
      provisional: false,
      sound: true,
    );

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, // Required to display a heads up notification
      badge: true,
      sound: true,
    );


    getDeviceToken();
  }
  // get the fcm device token
  static Future getDeviceToken({int maxRetires = 3}) async {
    try {
      String? token;

      // get the device fcm token
      token = await _firebaseMessaging.getToken();
      print("for android device token: $token");

      return token;
    } catch (e) {
      print("failed to get device token");
      if (maxRetires > 0) {
        print("try after 10 sec");
        await Future.delayed(Duration(seconds: 10));
        return getDeviceToken(maxRetires: maxRetires - 1);
      } else {
        return null;
      }
    }
  }

  static showLocalNotification(String title, String body, String payload) async {
    var androidNotificationDetail = AndroidNotificationDetails(
      '1',
      'general',
      priority: Priority.high,
      timeoutAfter: 5000,
      fullScreenIntent: true,
      enableVibration: true,
      importance: Importance.high,
      playSound: true,
      colorized: true,
      color: Color(0xff2390FA),
    );
    const iosNotificatonDetail = DarwinNotificationDetails(

    );
    var notificationDetails = NotificationDetails(
      iOS: iosNotificatonDetail,
      android: androidNotificationDetail,
    );
//

    if(Platform.isAndroid) {
      /// only using foreground service can color the background
      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
          ?.startForegroundService(
          1, title, body,
          notificationDetails: androidNotificationDetail);
    }
    flutterLocalNotificationsPlugin.show(1, title, body, notificationDetails);
    // flutterLocalNotificationsPlugin
    //     .resolvePlatformSpecificImplementation<
    //     AndroidFlutterLocalNotificationsPlugin>()
    //     ?.startForegroundService(
    //     1,  title, body,
    //     notificationDetails: androidNotificationDetail,
    //     payload: 'item x');
  }
}
