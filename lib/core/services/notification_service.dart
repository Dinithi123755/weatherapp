import 'package:flutter/material.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() {
    return _instance;
  }

  NotificationService._internal();

  Future<void> init() async {

    debugPrint('NotificationService initialized (stub)');
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {

    debugPrint('Notification [$id]: $title - $body');
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDateTime,
    String? payload,
  }) async {
    debugPrint(
      'Scheduled notification [$id]: $title - $body at $scheduledDateTime',
    );
  }

  Future<void> cancelNotification(int id) async {
    debugPrint('Canceled notification [$id]');
  }

  Future<void> cancelAllNotifications() async {
    debugPrint('Canceled all notifications');
  }

  void onDidReceiveNotificationResponse(dynamic notificationResponse) {
    debugPrint('Notification response: $notificationResponse');
  }
}
