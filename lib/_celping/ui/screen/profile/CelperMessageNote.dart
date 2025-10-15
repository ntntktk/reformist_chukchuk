// import 'package:flutter/material.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:lms_app/_data/_review/alarm/alarm.dart';
// import 'package:lms_app/_data/_review/celping/celping.dart';
// import 'package:lms_app/_data/_review/message/message.dart';
// // import 'package:your_project_name/services/message_service.dart';
// // import 'package:your_project_name/services/alarm_service.dart';
// // import 'package:your_project_name/widgets/back_title_home.dart';
// // import 'package:your_project_name/widgets/message_row.dart';
// // import 'package:your_project_name/widgets/message_note_input.dart';

// class CelperMessageNote extends StatefulWidget {
//   final int celperIdx;

//   const CelperMessageNote({Key? key, required this.celperIdx})
//       : super(key: key);

//   @override
//   _CelperMessageNoteState createState() => _CelperMessageNoteState();
// }

// class _CelperMessageNoteState extends State<CelperMessageNote> {
//   final ScrollController _scrollController = ScrollController();
//   // final MessageService _messageService = MessageService();
//   // final AlarmService _alarmService = AlarmService();

//   late int messageRoomIdx;
//   List<dynamic> messageList = [];
//   bool messageLast = false;
//   int messagePage = 0;
//   Map<String, dynamic>? otherInfo;

//   @override
//   void initState() {
//     super.initState();
//     _initializeData();
//   }

//   Future<void> _initializeData() async {
//     final response = await AuthService(apiClient: apiClient)
//         // otherInfo = await AuthService(apiClient: apiClient)
//         .getCelperByIdx(widget.celperIdx);
//     otherInfo = response?.data['content'];
//     // _messageService.getCelperByIdx(widget.celperIdx);
//     messageRoomIdx = await _getMessageRoomIdx(otherInfo!);
//     await _getMessageList(messageRoomIdx);
//   }

//   Future<int> _getMessageRoomIdx(Map<String, dynamic> other) async {
//     final res = await MessageService(apiClient: apiClient)
//         .getMessageRooms(0, "ALL", other['idx'], widget.celperIdx);
//     // _messageService.getMessageRooms(0, "ALL", other['idx']);
//     final msgRooms = res?.data['content'];
//     if (msgRooms?.isNotEmpty ?? false) {
//       // if (res?.isNotEmpty ?? false) {
//       setState(() => messageRoomIdx = msgRooms?.first['idx']);
//       // setState(() => messageRoomIdx = res?.first['idx']);
//       return msgRooms.first['idx'];
//       // res.first['idx'];
//     }

//     final data = {'celperUserIdx': other['idx'], 'celperIdx': widget.celperIdx};
//     final newRoom =
//         await MessageService(apiClient: apiClient).postMessageRoom(data);
//     // _messageService.postMessageRoom(data);
//     setState(() => messageRoomIdx = newRoom?.data['idx']);
//     return newRoom?.data['idx'];
//   }

//   Future<void> _getMessageList(int roomIdx) async {
//     final res =
//         await MessageService(apiClient: apiClient).getMessages(roomIdx, 0);
//     // _messageService.getMessages(roomIdx, 0);
//     setState(() {
//       messageList = res['content'];
//       messageLast = res['last'];
//       messagePage++;
//     });
//   }

//   Future<void> _getMoreMessages() async {
//     if (messageLast) return;

//     final res = await MessageService(apiClient: apiClient)
//         .getMessages(messageRoomIdx, messagePage);
//     // _messageService.getMessages(messageRoomIdx, messagePage);
//     setState(() {
//       messageList.addAll(res?.data['content']);
//       messageLast = res?.data['last'];
//       messagePage++;
//     });
//   }

//   Future<void> _addChat(String message) async {
//     if (message.isEmpty) return;

//     final messageData = {
//       'writeCelperIdx': otherInfo!['idx'],
//       'message': message,
//     };

//     final res = await MessageService(apiClient: apiClient)
//         .postMessage(messageRoomIdx, messageData);
//     // _messageService.postMessage(messageRoomIdx, messageData);
//     if (res['status'] == 201) {
//       setState(() {
//         messageList.insert(0, {
//           'writeCelper': {'idx': otherInfo!['idx']},
//           'message': message,
//         });
//       });

//       await AlarmService(apiClient: apiClient).sendAlarm({
//         // _alarmService.sendAlarm({
//         'alarmType': 'MESSAGENOTE',
//         'title': "${otherInfo!['profileName']}님이",
//         'content': '새로운 메시지를 보냈습니다.',
//         'celperIdx': otherInfo!['idx'],
//         'targetCelperIdx': widget.celperIdx,
//         'noteRoomIdx': messageRoomIdx,
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             BackTitleHome(
//                 navigation: Navigator.of(context),
//                 title: '쪽지',
//                 resetName: 'Home'),
//             SizedBox(height: 10),
//             Center(child: Text('쪽지는 간단히 도움요청은 셀핑으로 진행해주세요.')),
//             Expanded(
//               child: ListView.builder(
//                 controller: _scrollController,
//                 reverse: true,
//                 itemCount: messageList.length,
//                 itemBuilder: (context, index) {
//                   return MessageRow(chatItem: messageList[index]);
//                 },
//                 onEndReached: _getMoreMessages,
//               ),
//             ),
//             MessageNoteInput(
//               addChatFnc: _addChat,
//               clickAddP: () {},
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
