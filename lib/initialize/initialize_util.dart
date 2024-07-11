import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';

class InitializeUtil {
  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    await initializeFirebase();
    await initializeFirebaseNotification();
    // await AmplitudeUtil.init();
  }

  static Future<void> initializeFirebase() async {
    FirebaseOptions currentPlatform = await BuildConfig.initializeFirebaseOption();
    await Firebase.initializeApp(options: currentPlatform);

    FirebaseAnalytics analytics =  FirebaseAnalytics.instance;
    analytics.logAppOpen();
  }

  static Future<void> initializeFirebaseNotification() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    /// 런타임 시 FCM 자동 초기화 다시 사용 설정
    await messaging.setAutoInitEnabled(true);

    if (Platform.isAndroid) {
      final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      String releaseVersion = androidInfo.version.release;
      final int dotIndex = releaseVersion.indexOf('.');
      int androidVersion = 13;

      if (dotIndex == -1) {
        androidVersion = int.parse(releaseVersion);
      } else {
        androidVersion = int.parse(releaseVersion.substring(0, dotIndex));
      }

      /// 안드로이드 버전이 13 이상일 경우 알림 허가를 받아야함.
      if (androidVersion >= 13) {
        await messaging.requestPermission(
          alert: true,
          announcement: false,
          badge: false,
          carPlay: false,
          criticalAlert: false,
          provisional: false,
          sound: true,
        );
      }
    } else if (Platform.isIOS) {
      await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: false,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: false,
        sound: true,
      );
    }
  }
}