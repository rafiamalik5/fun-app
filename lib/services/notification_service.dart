import 'dart:math' as Importance;

import 'package:flutter/scheduler.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: null,
    );
    await _plugin.initialize(initSettings);
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    _initialized = true;
  }

  Future<void> showSimple(String title, String body) async {
    final androidDetails = AndroidNotificationDetails(
      'fun_channel',
      'Fun Channel',
      importance: Importance.max,
      priority: Priority.high,
    );
    final details = NotificationDetails(android: androidDetails);
    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
    );
  }
}

class AndroidInitializationSettings {
  const AndroidInitializationSettings();
}

class FlutterLocalNotificationsPlugin {}

class AndroidNotificationDetails {
  const AndroidNotificationDetails(
    String s,
    String s, {
    required priority,
    required Function<T extends num>(Map, b) importance,
  });
}

class b {}

class NotificationDetails {
  const NotificationDetails({required android});
}
