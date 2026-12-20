import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  // Време кога секој ден се прикажува потсетникот
  final int hour = 12;
  final int minute = 0;

  final notifications = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    await notifications.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );

    // Дозвола за нотификации (потребна од Android 13)
    await FirebaseMessaging.instance.requestPermission();

    await scheduleDailyReminder();
  }

  Future<void> scheduleDailyReminder() async {
    final now = DateTime.now();
    var time = DateTime(now.year, now.month, now.day, hour, minute);
    if (time.isBefore(now)) {
      time = DateTime(now.year, now.month, now.day + 1, hour, minute);
    }

    await notifications.zonedSchedule(
      id: 0,
      title: 'Рецепт на денот',
      body: 'Отвори ја апликацијата и види го рандом рецептот на денот!',
      scheduledDate: tz.TZDateTime.from(time, tz.UTC),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails('daily_recipe', 'Рецепт на денот'),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
