// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/SelectionScreen.dart';

// class PaymentScreen extends StatefulWidget {
//   final Map<String, dynamic> data;
//   PaymentScreen({required this.data});

//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }

// class _PaymentScreenState extends State<PaymentScreen> {
//   String selectedPaymentMethod = "카드 결제"; // 기본 선택 결제 방식
//   List<String> paymentMethods = ["카드 결제", "계좌이체", "간편결제 (카카오페이)", "가상계좌"];

//   TextEditingController promoCodeController = TextEditingController();
//   bool promoApplied = false;
//   double discountAmount = 0.0;

//   /// 원래 가격
//   double originalPrice = 50000.0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("결제 진행")),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             _buildServiceSummary(), // 🔹 1. 서비스 정보
//             _buildPaymentOptions(), // 🔹 2. 결제 방법 선택
//             _buildPromoCodeSection(), // 🔹 3. 할인 코드 적용
//             _buildTotalAmount(), // 🔹 4. 최종 결제 금액 확인
//             _buildPaymentButton(context), // 🔹 5. 결제 버튼
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 1. 서비스 정보 (결제할 항목)
//   Widget _buildServiceSummary() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("📝 결제할 서비스",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 10),
//           ListTile(
//             leading: CircleAvatar(
//                 backgroundImage: NetworkImage(widget.data['image'])),
//             title: Text(widget.data["name"],
//                 style: TextStyle(fontWeight: FontWeight.bold)),
//             subtitle: Text(widget.data["category"]),
//             trailing: Text("₩${originalPrice.toInt()}",
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blue)),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 2. 결제 방법 선택
//   Widget _buildPaymentOptions() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("💳 결제 방법 선택",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Column(
//             children: paymentMethods.map((method) {
//               return RadioListTile(
//                 title: Text(method),
//                 value: method,
//                 groupValue: selectedPaymentMethod,
//                 onChanged: (value) {
//                   setState(() {
//                     selectedPaymentMethod = value.toString();
//                   });
//                 },
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 3. 할인 코드 적용
//   Widget _buildPromoCodeSection() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("🎟 할인 코드 입력",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Row(
//             children: [
//               Expanded(
//                 child: TextField(
//                   controller: promoCodeController,
//                   decoration: InputDecoration(
//                     hintText: "프로모션 코드 입력",
//                     border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10),
//               ElevatedButton(
//                 onPressed: () {
//                   setState(() {
//                     if (promoCodeController.text == "DISCOUNT10") {
//                       discountAmount = originalPrice * 0.10; // 10% 할인
//                       promoApplied = true;
//                     } else {
//                       discountAmount = 0.0;
//                       promoApplied = false;
//                     }
//                   });
//                 },
//                 child: Text("적용"),
//               ),
//             ],
//           ),
//           if (promoApplied)
//             Padding(
//               padding: EdgeInsets.only(top: 5),
//               child: Text("✅ 할인 적용됨! -₩${discountAmount.toInt()}",
//                   style: TextStyle(
//                       color: Colors.green, fontWeight: FontWeight.bold)),
//             ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 4. 최종 결제 금액 확인
//   Widget _buildTotalAmount() {
//     double finalPrice = originalPrice - discountAmount;

//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Divider(),
//           Text("💰 최종 결제 금액",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("총 금액", style: TextStyle(fontSize: 16)),
//               Text("₩${originalPrice.toInt()}"),
//             ],
//           ),
//           if (promoApplied)
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("할인 적용",
//                     style: TextStyle(fontSize: 16, color: Colors.green)),
//                 Text("-₩${discountAmount.toInt()}",
//                     style: TextStyle(color: Colors.green)),
//               ],
//             ),
//           SizedBox(height: 5),
//           Divider(),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("최종 결제 금액",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text("₩${finalPrice.toInt()}",
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.red)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 5. 결제 버튼
//   Widget _buildPaymentButton(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: ElevatedButton(
//         onPressed: () {
//           Navigator.push(context,
//               MaterialPageRoute(builder: (context) => RequestScreen()));
//         },
//         style: ElevatedButton.styleFrom(
//           padding: EdgeInsets.all(15),
//           backgroundColor: Colors.green,
//         ),
//         child:
//             Text("결제 완료", style: TextStyle(fontSize: 18, color: Colors.white)),
//       ),
//     );
//   }
// }

// /// **요청 진행 화면 (Request Screen) - 다음 단계**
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
