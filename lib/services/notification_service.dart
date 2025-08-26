// import 'package:fluttertoast/fluttertoast.dart';

// // class NotificationService {
// //   static void sendSmsMock(String phone, String message) {
// //     print("📩 Mock SMS to $phone: $message");
// //     Fluttertoast.showToast(msg: "SMS sent to $phone");
// //   }
// // }
// import 'dart:developer';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationService {
//   static void sendSmsMock(String phone, String message) {
//     print("📩 Mock SMS to $phone: $message");
//     Fluttertoast.showToast(msg: "SMS sent to $phone");
//   }

//   static final NotificationService _instance = NotificationService._internal();
//   factory NotificationService() => _instance;
//   NotificationService._internal();

//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   bool mockSms = true; // Default, can be overridden from ApiProvider

//   Future<void> init() async {
//     const AndroidInitializationSettings androidInit =
//         AndroidInitializationSettings('@mipmap/ic_launcher');
//     const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
//     const InitializationSettings initSettings =
//         InitializationSettings(android: androidInit, iOS: iosInit);

//     await _flutterLocalNotificationsPlugin.initialize(initSettings);
//   }

//   /// Mock SMS (console + toast)
//   // Future<void> sendSmsMock(String phone, String message) async {
//   //   if (!mockSms) return;
//   //   log("[Mock SMS] To: $phone | $message");
//   //   Fluttertoast.showToast(msg: "Mock SMS sent to $phone");
//   // }

//   /// Schedule a local notification
//   Future<void> scheduleReminder(
//       String phone, String message, DateTime scheduledAt) async {
//     final androidDetails = const AndroidNotificationDetails(
//       'reminder_channel',
//       'Reminders',
//       channelDescription: 'Channel for scheduled reminders',
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//     const iosDetails = DarwinNotificationDetails();
//     final details =
//         NotificationDetails(android: androidDetails, iOS: iosDetails);

//     // await _flutterLocalNotificationsPlugin.zonedSchedule(
//     //   scheduledAt.millisecondsSinceEpoch ~/ 1000,
//     //   "Reminder for $phone",
//     //   message,
//     //   scheduledAt.toLocal(),
//     //   details,
//     //   androidAllowWhileIdle: true,
//     //   uiLocalNotificationDateInterpretation:
//     //       UILocalNotificationDateInterpretation.absoluteTime,
//     //   matchDateTimeComponents: DateTimeComponents.time, // daily/time match
//     // );

//     log("[Reminder Scheduled] $phone → $message at $scheduledAt");
//   }

//   /// Mock push
//   Future<void> sendPushMock(String userId, Map<String, dynamic> payload) async {
//     log("[Mock Push] To userId: $userId | Payload: $payload");
//     Fluttertoast.showToast(msg: "Mock Push sent to $userId");
//   }
// }
