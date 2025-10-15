// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/widget/CCNotificationList.dart';

// /// **📌 Notification Page: 사용자 알림 리스트**
// class NotificationPage extends StatefulWidget {
//   const NotificationPage({super.key});

//   @override
//   _NotificationPageState createState() => _NotificationPageState();
// }

// class _NotificationPageState extends State<NotificationPage> {
//   List<Map<String, dynamic>> notifications = [
//     {"title": "📢 새 이벤트!", "message": "10% 할인 쿠폰이 도착했어요!", "read": false},
//     {"title": "✅ 요청 승인됨", "message": "전문가 상담 요청이 승인되었습니다.", "read": false},
//     {"title": "⏳ 요청 진행 중", "message": "채팅 요청에 답장이 왔어요.", "read": true},
//   ];

//   /// **📌 알림 읽음 처리**
//   void _markAsRead(int index) {
//     setState(() {
//       notifications[index]["read"] = true;
//     });
//   }

//   /// **📌 알림 삭제 기능**
//   void _deleteNotification(int index) {
//     setState(() {
//       notifications.removeAt(index);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("🔔 알림")),
//       body: CCNotificationList(
//         notifications: notifications,
//         markAsRead: _markAsRead,
//         deleteNotification: _deleteNotification,
//       ),
//     );
//   }
// }
