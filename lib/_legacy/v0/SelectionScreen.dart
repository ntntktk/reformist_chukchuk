// import 'package:flutter/material.dart';

// class SelectionScreen extends StatelessWidget {
//   final Map<String, dynamic> data; // 탐색 화면에서 선택한 데이터

//   SelectionScreen({required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(data["name"])),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             _buildProfileSection(), // 🔹 1. 프로필 정보
//             _buildReviewSection(), // 🔹 2. 리뷰 및 평점
//             _buildServiceInfo(), // 🔹 3. 제공 서비스 및 가격 정보
//             _buildConsultationOptions(), // 🔹 4. 상담 및 요청 옵션
//             _buildActionButton(context), // 🔹 5. 결제 화면으로 이동 버튼
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 1. 프로필 정보
//   Widget _buildProfileSection() {
//     return Container(
//       padding: EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.blue[50],
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         children: [
//           CircleAvatar(
//               backgroundImage: NetworkImage(data['image']), radius: 50),
//           SizedBox(height: 10),
//           Text(data["name"],
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//           Text(data["category"],
//               style: TextStyle(fontSize: 16, color: Colors.grey)),
//         ],
//       ),
//     );
//   }

//   /// 🔹 2. 리뷰 및 평점
//   Widget _buildReviewSection() {
//     return Padding(
//       padding: EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("⭐ 평점: ${data['rating']}",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Text("사용자 후기:"),
//           ...List.generate(
//               3, (index) => _buildReviewItem("리뷰 ${index + 1} - 만족도 높음 👍")),
//         ],
//       ),
//     );
//   }

//   Widget _buildReviewItem(String review) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 3),
//       child: Row(
//         children: [
//           Icon(Icons.comment, color: Colors.grey),
//           SizedBox(width: 5),
//           Expanded(child: Text(review)),
//         ],
//       ),
//     );
//   }

//   /// 🔹 3. 제공 서비스 및 가격 정보
//   Widget _buildServiceInfo() {
//     return Padding(
//       padding: EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("📌 제공 서비스",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           _buildServiceItem("1:1 온라인 상담", "₩50,000"),
//           _buildServiceItem("포트폴리오 피드백", "₩70,000"),
//           _buildServiceItem("심층 코칭 세션", "₩100,000"),
//         ],
//       ),
//     );
//   }

//   Widget _buildServiceItem(String service, String price) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 3),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(service),
//           Text(price,
//               style:
//                   TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
//         ],
//       ),
//     );
//   }

//   /// 🔹 4. 상담 및 요청 옵션
//   Widget _buildConsultationOptions() {
//     return Padding(
//       padding: EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("💬 상담 방식 선택",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           _buildOptionChip("채팅 상담"),
//           _buildOptionChip("음성 통화"),
//           _buildOptionChip("화상 미팅"),
//         ],
//       ),
//     );
//   }

//   Widget _buildOptionChip(String option) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 3),
//       child: ChoiceChip(
//         label: Text(option),
//         selected: false,
//         onSelected: (bool selected) {},
//       ),
//     );
//   }

//   /// 🔹 5. 결제 화면으로 이동 버튼
//   Widget _buildActionButton(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(10),
//       child: ElevatedButton(
//         onPressed: () {
//           Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (context) => PaymentScreen(data: data)));
//         },
//         style: ElevatedButton.styleFrom(padding: EdgeInsets.all(15)),
//         child: Text("의뢰하기 (결제 진행)", style: TextStyle(fontSize: 18)),
//       ),
//     );
//   }
// }

// /// **결제 화면 (Payment Screen) - 다음 단계**
// class PaymentScreen extends StatelessWidget {
//   final Map<String, dynamic> data;
//   PaymentScreen({required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("결제 진행")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("결제 옵션을 선택하세요", style: TextStyle(fontSize: 20)),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(context,
//                     MaterialPageRoute(builder: (context) => RequestScreen()));
//               },
//               child: Text("결제 완료"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// **요청 진행 화면 (Request Screen) - 상담 진행 단계**
// class RequestScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("요청 진행")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("전문가와의 상담이 진행됩니다", style: TextStyle(fontSize: 20)),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(context,
//                     MaterialPageRoute(builder: (context) => ReviewScreen()));
//               },
//               child: Text("요청 완료"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// **리뷰 작성 화면 (Review Screen)**
// class ReviewScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("리뷰 작성")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("이용 후기를 남겨주세요!", style: TextStyle(fontSize: 20)),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.popUntil(context, (route) => route.isFirst);
//               },
//               child: Text("홈으로 돌아가기"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
