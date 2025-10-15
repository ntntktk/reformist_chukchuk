// import 'package:flutter/material.dart';

// class CCNotificationItem extends StatelessWidget {
//   final int index;
//   final Map<String, dynamic> notification;
//   final Function(int) markAsRead;
//   final Function(int) deleteNotification;

//   const CCNotificationItem({
//     super.key,
//     required this.index,
//     required this.notification,
//     required this.markAsRead,
//     required this.deleteNotification,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dismissible(
//       key: Key(notification["title"]),
//       background: Container(color: Colors.red),
//       onDismissed: (direction) => deleteNotification(index),
//       child: ListTile(
//         leading: Icon(
//           notification["read"]
//               ? Icons.notifications_none
//               : Icons.notifications_active,
//           color: notification["read"] ? Colors.grey : Colors.blue,
//         ),
//         title: Text(
//           notification["title"],
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: notification["read"] ? Colors.grey : Colors.black,
//           ),
//         ),
//         subtitle: Text(notification["message"]),
//         onTap: () => markAsRead(index),
//       ),
//     );
//   }
// }
