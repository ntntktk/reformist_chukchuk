// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/widget/CCNotificationItem.dart';

// class CCNotificationList extends StatelessWidget {
//   final List<Map<String, dynamic>> notifications;
//   final Function(int) markAsRead;
//   final Function(int) deleteNotification;

//   const CCNotificationList({
//     super.key,
//     required this.notifications,
//     required this.markAsRead,
//     required this.deleteNotification,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: notifications.length,
//       itemBuilder: (context, index) {
//         final notification = notifications[index];
//         return CCNotificationItem(
//           index: index,
//           notification: notification,
//           markAsRead: markAsRead,
//           deleteNotification: deleteNotification,
//         );
//       },
//     );
//   }
// }
