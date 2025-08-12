import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi_network/network.dart';
import 'package:ongi_network/request.dart';
import 'token_controller.dart';
import 'package:dio/dio.dart';

import '../../request_body/generated/register_fcm.dart' as request_register_fcm;
import '../../response_body/generated/register_fcm.dart'
    as response_register_fcm;

import '../controller_manager.dart';

class FCMController extends IController {
  static const androidChannelId = 'Notification';
  static const androidChannelName = 'Notification';
  static const androidChannelDesc = '';

  @override
  Future<void> init() async {
    await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform,
    );

    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );

    // Android용 새 Notification Channel
    const androidNotificationChannel = AndroidNotificationChannel(
      androidChannelId, // 임의의 id
      androidChannelName, // 설정에 보일 채널명
      description: androidChannelDesc, // 설정에 보일 채널 설명
      importance: Importance.max,
    );

    // Notification Channel을 디바이스에 생성
    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidNotificationChannel);

    await flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: onMessageOpenedAppForeground,
    );

    // 앱이 포그라운드에서 알림이 왔을때(자동으로 수신이 안됨, Local Notification으로 처리)
    FirebaseMessaging.onMessage.listen((RemoteMessage rm) {
      var notification = rm.notification;
      var android = rm.notification?.android;

      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          0,
          notification.title,
          notification.body,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              androidChannelId,
              androidChannelName,
              importance: Importance.high,
            ),
            iOS: DarwinNotificationDetails(
              presentAlert: true, // 알림 시 경고 표시
              presentBadge: true, // 앱 배지 업데이트
              presentSound: true, // 알림 사운드 재생
              subtitle: 'Subtitle', // 알림의 서브 타이틀
              sound: 'default', // 사운드 파일 이름 또는 'default'
            ),
          ),
          payload: jsonEncode(rm.data),
        );
      }
    });

    // 앱이 백그라운드 상태에서 알림을 클릭해서 포그라운드로 돌아왔을때
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage? message) async {
      if (message != null) {
        await onMessageOpenedApp(message.data);
      }
    });
  }

  // 앱이 포그라운드 상태에서 알림을 클릭했을때
  Future<void> onMessageOpenedAppForeground(
    NotificationResponse notificationResponse,
  ) async {
    if (notificationResponse.payload != null) {
      await onMessageOpenedApp(jsonDecode(notificationResponse.payload!));
    }
  }

  // 앱이 완전히 종료된 상태에서 알림을 클랙해서 실행했을때
  Future<bool> consumeInitMessage() async {
    var initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      await onMessageOpenedApp(initialMessage.data);
      return true;
    }

    return false;
  }

  Future<void> onMessageOpenedApp(Map<String, dynamic> data) async {
    // moveToHomePage(true, null);
  }

  void saveToken(BuildContext context) async {
    String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
    } on FirebaseException catch (e) {
      log("[FCMController] FCM Token Exception: ${e.message}");
    }
    final deviceInfo = DeviceInfoPlugin();
    String platform = '';
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      platform = 'ANDROID';
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      platform = 'IOS';
    }
    if (fcmToken != null) {
      var request = Request(
        RegisterFCM,
        request_register_fcm.RegisterFcm(
          token: fcmToken,
          platform: platform,
          deviceId: '',
        ),
      );
      var response = await sendHttp(
        context,
        request,
        response_register_fcm.RegisterFcm.fromJson,
      );
      if (response.statusCode == 200) {
        print('fcm저장');
      } else {
        print(response.statusCode);
        print('fcm저장 실패');
      }
    }
  }

  Future test(BuildContext context) async{
    String uri = 'https://ongissu.shop/push/test/token';
    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);
    String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
    } on FirebaseException catch (e) {
      log("[FCMController] FCM Token Exception: ${e.message}");
    }
    final response = await dio.post(
      uri,
      data: {
        "token": fcmToken,
        "title": "string",
        "body": "string"
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 200) {
      print("성공");
    } else if (response.statusCode == 403){
      print("권한 없음");
    } else if (response.statusCode == 404){
      // TODO : reissue or loginPage
    }else{
      print("통신 실패");
      print(response.statusCode);
    }
  }
}
