import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:to_do_app/features/tasks/data/tasks.dart';

class TaskHelper {
  static final notifications = FlutterLocalNotificationsPlugin();

  // ===== التجهيز: مرة وحدة بـ main =====
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox('tasks');

    try {
      tz.initializeTimeZones();
      await notifications.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
      );
      await notifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    } catch (e) {}
  }

  // ===== Hive =====
  static List<Task> getTasks() {
    final box = Hive.box('tasks');
    return box.values.map((value) => Task.fromMap(value)).toList();
  }

  static Future<void> saveTask(Task task) async {
    final box = Hive.box('tasks');
    await box.put(task.id, task.toMap());
    await cancelReminder(task.id);
    if (!task.isCompleted) {
      await scheduleReminder(task);
    }
  }

  static Future<void> deleteTask(Task task) async {
    final box = Hive.box('tasks');
    await box.delete(task.id);
    await cancelReminder(task.id);
  }

  // ===== الإشعارات =====
  static Future<void> scheduleReminder(Task task) async {
    if (task.reminderTime.isBefore(DateTime.now())) return;
    try {
      await notifications.zonedSchedule(
        id: task.id,
        title: task.title,
        body: 'Task reminder',
        scheduledDate: tz.TZDateTime.from(task.reminderTime, tz.UTC),
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'tasks',
            'Tasks',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
    } catch (e) {}
  }

  static Future<void> cancelReminder(int id) async {
    try {
      await notifications.cancel(id: id);
    } catch (e) {}
  }
}
