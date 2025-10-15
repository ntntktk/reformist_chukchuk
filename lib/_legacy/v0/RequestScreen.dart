// import 'package:flutter/material.dart';

// class RequestScreen extends StatefulWidget {
//   @override
//   _RequestScreenState createState() => _RequestScreenState();
// }

// class _RequestScreenState extends State<RequestScreen> {
//   String requestStatus = "대기 중"; // 요청 상태 ("대기 중", "진행 중", "완료됨")
//   List<Map<String, String>> chatMessages = []; // 메시지 목록
//   TextEditingController messageController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("요청 진행 중")),
//       body: Column(
//         children: [
//           _buildRequestStatus(), // 🔹 1. 요청 상태 표시
//           _buildConsultationInfo(), // 🔹 2. 상담 정보 표시
//           _buildChatSection(), // 🔹 3. 실시간 채팅 기능
//           _buildRequestDetails(), // 🔹 4. 요청 상세 정보
//           _buildCompleteButton(context), // 🔹 5. 완료 버튼 (리뷰 화면으로 이동)
//         ],
//       ),
//     );
//   }

//   /// 🔹 1. 요청 상태 표시
//   Widget _buildRequestStatus() {
//     return Container(
//       padding: EdgeInsets.all(15),
//       color: Colors.blue[100],
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text("상태: $requestStatus",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 requestStatus = "진행 중"; // 상태 업데이트
//               });
//             },
//             child: Text("상담 시작"),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 2. 상담 정보 표시
//   Widget _buildConsultationInfo() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("📅 상담 일정",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Text("⏰ 2025년 2월 12일 (월) 오후 3시"),
//           SizedBox(height: 10),
//           Text("💬 상담 방식: 화상 미팅"),
//         ],
//       ),
//     );
//   }

//   /// 🔹 3. 실시간 채팅 기능
//   Widget _buildChatSection() {
//     return Expanded(
//       child: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               itemCount: chatMessages.length,
//               itemBuilder: (context, index) {
//                 return _buildChatBubble(chatMessages[index]["message"]!,
//                     chatMessages[index]["sender"]!);
//               },
//             ),
//           ),
//           _buildChatInputField(),
//         ],
//       ),
//     );
//   }

//   Widget _buildChatBubble(String message, String sender) {
//     bool isUser = sender == "user";
//     return Align(
//       alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         padding: EdgeInsets.all(10),
//         margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//         decoration: BoxDecoration(
//           color: isUser ? Colors.blue[200] : Colors.grey[300],
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Text(message, style: TextStyle(fontSize: 16)),
//       ),
//     );
//   }

//   /// 메시지 입력 필드
//   Widget _buildChatInputField() {
//     return Padding(
//       padding: EdgeInsets.all(10),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: messageController,
//               decoration: InputDecoration(
//                 hintText: "메시지 입력...",
//                 border:
//                     OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//               ),
//             ),
//           ),
//           SizedBox(width: 10),
//           IconButton(
//             icon: Icon(Icons.send, color: Colors.blue),
//             onPressed: () {
//               setState(() {
//                 chatMessages
//                     .add({"message": messageController.text, "sender": "user"});
//                 messageController.clear();
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 4. 요청 상세 정보
//   Widget _buildRequestDetails() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("📌 요청 상세 정보",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Text("- 요청 내용: 면접 준비 코칭"),
//           Text("- 전문가: 홍길동 (IT 컨설턴트)"),
//           Text("- 상담 방식: 화상 미팅"),
//           Text("- 예상 소요 시간: 1시간"),
//         ],
//       ),
//     );
//   }

//   /// 🔹 5. 완료 버튼 (리뷰 화면으로 이동)
//   Widget _buildCompleteButton(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: ElevatedButton(
//         onPressed: () {
//           setState(() {
//             requestStatus = "완료됨";
//           });
//           Navigator.push(
//               context, MaterialPageRoute(builder: (context) => ReviewScreen()));
//         },
//         style: ElevatedButton.styleFrom(
//           padding: EdgeInsets.all(15),
//           backgroundColor: Colors.green,
//         ),
//         child:
//             Text("상담 완료", style: TextStyle(fontSize: 18, color: Colors.white)),
//       ),
//     );
//   }
// }

// /// **리뷰 작성 화면 (Review Screen)**
// class ReviewScreen extends StatefulWidget {
//   @override
//   _ReviewScreenState createState() => _ReviewScreenState();
// }

// class _ReviewScreenState extends State<ReviewScreen> {
//   double rating = 5.0; // 기본 별점
//   TextEditingController reviewController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("리뷰 작성")),
//       body: Padding(
//         padding: EdgeInsets.all(15),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("⭐ 별점 주기",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             SizedBox(height: 5),
//             Slider(
//               value: rating,
//               min: 1,
//               max: 5,
//               divisions: 4,
//               label: "$rating",
//               onChanged: (double value) {
//                 setState(() {
//                   rating = value;
//                 });
//               },
//             ),
//             SizedBox(height: 10),
//             Text("✍ 리뷰 작성",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             SizedBox(height: 5),
//             TextField(
//               controller: reviewController,
//               decoration: InputDecoration(
//                 hintText: "후기를 입력하세요...",
//                 border:
//                     OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//               ),
//               maxLines: 4,
//             ),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.popUntil(context, (route) => route.isFirst);
//               },
//               child: Text("리뷰 제출"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
