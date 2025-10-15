// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';

// class ReviewScreen extends StatefulWidget {
//   @override
//   _ReviewScreenState createState() => _ReviewScreenState();
// }

// class _ReviewScreenState extends State<ReviewScreen> {
//   double rating = 5.0; // 기본 별점
//   double expertiseRating = 5.0; // 전문성 평가
//   double responseRating = 5.0; // 응대 태도 평가
//   double usefulnessRating = 5.0; // 실용성 평가
//   TextEditingController reviewController = TextEditingController();
//   File? _selectedImage; // 이미지 업로드
//   String aiRecommendedReview =
//       "AI 추천: 매우 만족스러운 상담이었습니다. 전문가의 깊은 지식과 친절한 응대가 돋보였습니다.";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("리뷰 작성")),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             _buildExpertProfile(), // 🔹 1. 전문가 프로필
//             _buildStarRating(), // 🔹 2. 별점 선택
//             _buildDetailedRatings(), // 🔹 3. 개별 평가 항목
//             _buildReviewInput(), // 🔹 4. 텍스트 리뷰 입력
//             _buildImageUpload(), // 🔹 5. 이미지 업로드 기능
//             _buildAIReviewSuggestion(), // 🔹 6. AI 리뷰 추천
//             _buildSubmitButton(context), // 🔹 7. 리뷰 제출 버튼
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 1. 전문가 프로필 정보
//   Widget _buildExpertProfile() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Row(
//         children: [
//           CircleAvatar(
//               backgroundImage: NetworkImage("https://via.placeholder.com/150"),
//               radius: 40),
//           SizedBox(width: 10),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("홍길동",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text("IT 컨설턴트"),
//               Text("총 리뷰 120개 | 평점 ⭐ 4.8"),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 2. 별점 선택 (드래그 가능)
//   Widget _buildStarRating() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("⭐ 서비스 전반 평가",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           Slider(
//             value: rating,
//             min: 1,
//             max: 5,
//             divisions: 4,
//             label: "$rating",
//             onChanged: (double value) {
//               setState(() {
//                 rating = value;
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 3. 개별 평가 항목 (전문성, 응대 태도, 실용성)
//   Widget _buildDetailedRatings() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("📊 상세 평가",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           _buildCategoryRating("📌 전문성", expertiseRating, (value) {
//             setState(() {
//               expertiseRating = value;
//             });
//           }),
//           _buildCategoryRating("💬 응대 태도", responseRating, (value) {
//             setState(() {
//               responseRating = value;
//             });
//           }),
//           _buildCategoryRating("🎯 실용성", usefulnessRating, (value) {
//             setState(() {
//               usefulnessRating = value;
//             });
//           }),
//         ],
//       ),
//     );
//   }

//   Widget _buildCategoryRating(
//       String title, double rating, Function(double) onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: TextStyle(fontSize: 16)),
//         Slider(
//           value: rating,
//           min: 1,
//           max: 5,
//           divisions: 4,
//           label: "$rating",
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }

//   /// 🔹 4. 텍스트 리뷰 입력
//   Widget _buildReviewInput() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("✍ 리뷰 작성",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           TextField(
//             controller: reviewController,
//             decoration: InputDecoration(
//               hintText: "후기를 입력하세요...",
//               border:
//                   OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//             ),
//             maxLines: 4,
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 5. 이미지 업로드 기능 (스크린샷, 자료 첨부 가능)
//   Widget _buildImageUpload() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("📸 자료 첨부 (선택 사항)",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           Row(
//             children: [
//               ElevatedButton(
//                 onPressed: () async {
//                   final pickedFile = await ImagePicker()
//                       .pickImage(source: ImageSource.gallery);
//                   if (pickedFile != null) {
//                     setState(() {
//                       _selectedImage = File(pickedFile.path);
//                     });
//                   }
//                 },
//                 child: Text("이미지 업로드"),
//               ),
//               if (_selectedImage != null) SizedBox(width: 10),
//               if (_selectedImage != null)
//                 Image.file(_selectedImage!, width: 50, height: 50),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 6. AI 리뷰 추천
//   Widget _buildAIReviewSuggestion() {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("🤖 AI 리뷰 추천",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SizedBox(height: 5),
//           Container(
//             padding: EdgeInsets.all(10),
//             decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(10)),
//             child: Text(aiRecommendedReview),
//           ),
//           SizedBox(height: 5),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 reviewController.text = aiRecommendedReview;
//               });
//             },
//             child: Text("AI 추천 리뷰 사용"),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 7. 리뷰 제출 버튼
//   Widget _buildSubmitButton(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(15),
//       child: ElevatedButton(
//         onPressed: () {
//           Navigator.popUntil(context, (route) => route.isFirst);
//         },
//         style: ElevatedButton.styleFrom(
//           padding: EdgeInsets.all(15),
//           backgroundColor: Colors.green,
//         ),
//         child:
//             Text("리뷰 제출", style: TextStyle(fontSize: 18, color: Colors.white)),
//       ),
//     );
//   }
// }
