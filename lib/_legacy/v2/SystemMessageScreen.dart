// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/model/message.dart';
// import 'package:lms_app/_chukchuk/widget/inbox/ChatBubble.dart';
// import 'package:lms_app/_chukchuk/widget/inbox/MessageInputField.dart';
// import 'package:lms_app/_chukchuk/widget/inbox/SystemMessageBubble.dart';
// import 'package:lms_app/_chukchuk/widget/inbox/TimeChangeTemplate.dart';

// class CCMessageScreen extends ConsumerStatefulWidget {
//   const CCMessageScreen({super.key});

//   @override
//   _MessageScreenState createState() => _MessageScreenState();
// }

// class _MessageScreenState extends ConsumerState<CCMessageScreen> {
//   final TextEditingController _controller = TextEditingController();
//   final List<MessageModel> messages = [
//     MessageModel(
//         sender: "닉네임",
//         text:
//             "안녕하세요? 닉네임입니다.\n개인사정으로 인해 시간을 낼 수 없어서 이번 주 월요일에 진행하기로 한 커피챗 시간 변경 요청드립니다.\n원하는 시간대를 선택해주시면 감사하겠습니다.",
//         isMine: false),
//     MessageModel(
//         sender: "김멘티",
//         text:
//             "안녕하세요? 김멘티입니다.\n해당 시간 모두 제가 가능한 시간이 아니라서 죄송합니다. 혹시 다른 시간 가능하실까요?",
//         isMine: true),
//     MessageModel(text: "김멘티님이 시간 변경을 수락하였습니다.", isSystem: true),
//     MessageModel(text: "커피챗 시간이 2/18 12:00로 변경되었습니다.", isSystem: true),
//   ];

//   void _sendMessage() {
//     if (_controller.text.trim().isNotEmpty) {
//       setState(() {
//         messages.add(
//             MessageModel(sender: "나", text: _controller.text, isMine: true));
//       });
//       _controller.clear();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("닉네임"),
//         backgroundColor: Colors.grey[300],
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.close),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           TimeChangeTemplate(), // 🔹 시간 변경 템플릿 추가
//           Expanded(
//               child: MessageBody(messages: messages)), // 🔹 채팅 메시지 & 시스템 메시지 표시
//           MessageInputField(
//               controller: _controller, onSend: _sendMessage), // 🔹 입력 필드
//         ],
//       ),
//     );
//   }
// }

// /// **📌 채팅 메시지 리스트**
// class MessageBody extends StatelessWidget {
//   final List<MessageModel> messages;
//   const MessageBody({super.key, required this.messages});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       padding: const EdgeInsets.all(16),
//       itemCount: messages.length,
//       itemBuilder: (context, index) {
//         final message = messages[index];
//         if (message.isSystem) {
//           return SystemMessageBubble(message: message); // 🔹 시스템 메시지 처리
//         } else {
//           return ChatBubble(message: message); // 🔹 일반 메시지 처리
//         }
//       },
//     );
//   }
// }

// // class MessageScreen extends ConsumerWidget {
// //   const MessageScreen({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("닉네임"),
// //         backgroundColor: Colors.grey[300],
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.close),
// //             onPressed: () => Navigator.pop(context),
// //           ),
// //         ],
// //       ),
// //       body: const MessageBody(),
// //     );
// //   }
// // }

// // /// **📌 메시지 화면의 본문**
// // class MessageBody extends StatefulWidget {
// //   const MessageBody({super.key});

// //   @override
// //   _MessageBodyState createState() => _MessageBodyState();
// // }

// // class _MessageBodyState extends State<MessageBody> {
// //   int selectedTimeIndex = 0;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         const ProfileSection(), // 🔹 프로필 섹션
// //         const MessageBox(), // 🔹 메시지 박스
// //         TimeSelection(
// //           selectedIndex: selectedTimeIndex,
// //           onTimeSelected: (index) {
// //             setState(() {
// //               selectedTimeIndex = index;
// //             });
// //           },
// //         ), // 🔹 시간 선택 섹션
// //         const ActionButtons(), // 🔹 액션 버튼 섹션
// //       ],
// //     );
// //   }
// // }

// // /// **📌 프로필 섹션**
// // class ProfileSection extends StatelessWidget {
// //   const ProfileSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Row(
// //         children: [
// //           const CircleAvatar(radius: 24, backgroundColor: Colors.grey),
// //           const SizedBox(width: 12),
// //           const Text(
// //             "닉네임",
// //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // /// **📌 메시지 박스**
// // class MessageBox extends StatelessWidget {
// //   const MessageBox({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.grey[200],
// //         borderRadius: BorderRadius.circular(8),
// //       ),
// //       child: const Text(
// //         "안녕하세요? ○○○ 멘토입니다.\n"
// //         "개인사정으로 인해 시간을 낼 수 없어서 이번 주 월요일에 진행하기로 한 커피챗 시간 변경 요청드립니다.\n"
// //         "원하는 시간대를 선택해주시면 감사하겠습니다.",
// //         style: TextStyle(fontSize: 14),
// //       ),
// //     );
// //   }
// // }

// // /// **📌 시간 선택 섹션**
// // class TimeSelection extends StatelessWidget {
// //   final int selectedIndex;
// //   final Function(int) onTimeSelected;

// //   const TimeSelection({
// //     super.key,
// //     required this.selectedIndex,
// //     required this.onTimeSelected,
// //   });

// //   final List<String> timeOptions = const [
// //     "2/18 12:00",
// //     "2/19 12:00",
// //     "2/20 12:00",
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: List.generate(timeOptions.length, (index) {
// //         return RadioListTile<int>(
// //           title: Text(
// //             timeOptions[index],
// //             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
// //           ),
// //           value: index,
// //           groupValue: selectedIndex,
// //           onChanged: (value) => onTimeSelected(value!),
// //           activeColor: Colors.black,
// //         );
// //       }),
// //     );
// //   }
// // }

// // /// **📌 메시지 및 수락 버튼**
// // class ActionButtons extends StatelessWidget {
// //   const ActionButtons({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: OutlinedButton(
// //               onPressed: () {},
// //               style: OutlinedButton.styleFrom(
// //                 side: const BorderSide(color: Colors.grey),
// //                 foregroundColor: Colors.black,
// //                 padding: const EdgeInsets.symmetric(vertical: 12),
// //               ),
// //               child: const Text("메시지 보내기"),
// //             ),
// //           ),
// //           const SizedBox(width: 12),
// //           Expanded(
// //             child: ElevatedButton(
// //               onPressed: () {},
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.black,
// //                 foregroundColor: Colors.white,
// //                 padding: const EdgeInsets.symmetric(vertical: 12),
// //               ),
// //               child: const Text("수락하기"),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
