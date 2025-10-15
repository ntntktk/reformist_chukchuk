// import 'package:flutter/material.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:lms_app/_data/_review/alarm/alarm.dart';
// import 'package:lms_app/_data/_review/celping/celping.dart';
// import 'package:lms_app/_data/_review/message/message.dart';
// // import 'package:your_app/services/celping_service.dart'; // Replace with actual service import
// // import 'package:your_app/components/back_title_home.dart'; // Replace with actual component import
// // import 'package:your_app/components/message_row.dart'; // Replace with actual component import
// // import 'package:your_app/components/message_note_input.dart'; // Replace with actual component import

// class ProfileCelperMessageNote extends StatefulWidget {
//   final dynamic navigation;
//   final dynamic route;

//   const ProfileCelperMessageNote(
//       {Key? key, required this.navigation, required this.route})
//       : super(key: key);

//   @override
//   _ProfileCelperMessageNoteState createState() =>
//       _ProfileCelperMessageNoteState();
// }

// class _ProfileCelperMessageNoteState extends State<ProfileCelperMessageNote> {
//   final ScrollController _scrollController = ScrollController();
//   String? messageRoomIdx;
//   List<dynamic> messageList = [];
//   bool messageLast = false;
//   int messagePage = 0;
//   Map<String, dynamic>? otherInfo;

//   @override
//   void initState() {
//     super.initState();
//     _initialize();
//   }

//   Future<void> _initialize() async {
//     final celperIdx = widget.route['params']['celperIdx'];
//     final noteRoomIdx = widget.route['params']['noteRoomIdx'];

//     final getAccountRes =
//         await AuthService(apiClient: apiClient).getCelperByIdx(celperIdx);
//     // CelpingService.getCelperByIdx(celperIdx);
//     setState(() {
//       otherInfo = getAccountRes?.data;
//       messageRoomIdx = noteRoomIdx;
//     });

//     if (messageRoomIdx != null) {
//       await _getMessageList(messageRoomIdx!);
//     }
//   }

//   Future<void> _getMessageList(String roomIdx) async {
//     final res = await MessageService(apiClient: apiClient)
//         .getMessages(int.parse(roomIdx), 0);
//     // CelpingService.getMessages(roomIdx, 0);
//     if (res != null) {
//       setState(() {
//         messageList = res.data['content'];
//         messageLast = res.data['last'];
//         messagePage += 1;
//       });
//     }
//   }

//   Future<void> _getMoreMessage() async {
//     if (messageLast) return;

//     final res = await MessageService(apiClient: apiClient)
//         .getMessages(int.parse(messageRoomIdx!), messagePage);
//     // CelpingService.getMessages(messageRoomIdx!, messagePage);
//     if (res != null) {
//       setState(() {
//         messageList.addAll(res.data['content']);
//         messageLast = res.data['last'];
//         messagePage += 1;
//       });
//     }
//   }

//   Future<void> _addChat(Map<String, String> data) async {
//     final messageData = {
//       'writeCelperIdx': otherInfo?['idx'],
//       'message': data['message'],
//     };

//     final res = await MessageService(apiClient: apiClient)
//         .postMessage(int.parse(messageRoomIdx!), messageData);
//     // CelpingService.postMessage(messageRoomIdx!, messageData);
//     if (res?.statusCode == 201) {
//       setState(() {
//         messageList.insert(0, {
//           'writeCelper': {'idx': otherInfo?['idx']},
//           'message': data['message'],
//         });
//       });

//       await AlarmService(apiClient: apiClient).sendAlarm({
//         // CelpingService.sendAlarm({
//         'alarmType': 'MESSAGENOTE',
//         'title': '${otherInfo?['profileName']}님이',
//         'content': '새로운 쪽지를 보냈습니다.',
//         'celperIdx': otherInfo?['idx'],
//         'targetCelperIdx': otherInfo?['idx'],
//         'noteRoomIdx': messageRoomIdx,
//       });
//     }
//   }

//   void _clickAddP() {
//     // Implement additional functionality if needed
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: KeyboardAvoidingView(
//         behavior: Platform.isIOS
//             ? ScrollViewBehavior.padding
//             : ScrollViewBehavior.none,
//         child: SafeArea(
//           child: Column(
//             children: [
//               BackTitleHome(
//                 navigation: widget.navigation,
//                 title: '쪽지',
//                 resetName: 'Home',
//               ),
//               const SizedBox(height: 10),
//               Center(
//                 child: Text(
//                   '쪽지는 간단히 도움요청은 셀핑으로 진행해주세요.',
//                   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//                 ),
//               ),
//               Expanded(
//                 child: ListView.builder(
//                   controller: _scrollController,
//                   reverse: true,
//                   itemCount: messageList.length,
//                   itemBuilder: (context, index) {
//                     return MessageRow(
//                       navigation: widget.navigation,
//                       chatItem: messageList[index],
//                     );
//                   },
//                   physics: const AlwaysScrollableScrollPhysics(),
//                 ),
//               ),
//               MessageNoteInput(
//                 addChatFnc: _addChat,
//                 clickAddP: _clickAddP,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
