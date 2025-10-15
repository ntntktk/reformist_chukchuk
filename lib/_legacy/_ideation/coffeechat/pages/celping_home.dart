// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/coffeechat/data/provider/question_notifier.dart';
// // import 'question_notifier.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// // ✅ 모델 임포트
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/QuestionModel.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ReviewModel.dart';

// // ✅ Firestore + 더미 데이터 제공 Provider
// final questionProvider = FutureProvider<List<QuestionModel>>((ref) async {
//   return await getQuestions();
// });

// final expertProvider = FutureProvider<List<ExpertModel>>((ref) async {
//   return await getExperts();
// });

// final reviewProvider = FutureProvider<List<ReviewModel>>((ref) async {
//   return await getReviews();
// });

// // ✅ Firestore에서 질문 가져오기 (없으면 더미 데이터 사용)
// Future<List<QuestionModel>> getQuestions() async {
//   try {
//     QuerySnapshot snapshot =
//         await FirebaseFirestore.instance.collection('questions').get();

//     if (snapshot.docs.isEmpty) {
//       return dummyQuestions.map((q) => QuestionModel.fromJson(q)).toList();
//     }

//     return snapshot.docs
//         .map((doc) => QuestionModel.fromFirestore(doc))
//         .toList();
//   } catch (e) {
//     print("Firestore 오류: $e");
//     return dummyQuestions.map((q) => QuestionModel.fromJson(q)).toList();
//   }
// }

// // ✅ Firestore에서 전문가 가져오기 (없으면 더미 데이터 사용)
// Future<List<ExpertModel>> getExperts() async {
//   try {
//     QuerySnapshot snapshot =
//         await FirebaseFirestore.instance.collection('experts').get();

//     if (snapshot.docs.isEmpty) {
//       return dummyExperts.map((e) => ExpertModel.fromJson(e)).toList();
//     }

//     return snapshot.docs.map((doc) => ExpertModel.fromFirestore(doc)).toList();
//   } catch (e) {
//     print("Firestore 오류: $e");
//     return dummyExperts.map((e) => ExpertModel.fromJson(e)).toList();
//   }
// }

// // ✅ Firestore에서 리뷰 가져오기 (없으면 더미 데이터 사용)
// Future<List<ReviewModel>> getReviews() async {
//   try {
//     QuerySnapshot snapshot =
//         await FirebaseFirestore.instance.collection('reviews').get();

//     if (snapshot.docs.isEmpty) {
//       return dummyReviews.map((r) => ReviewModel.fromJson(r)).toList();
//     }

//     return snapshot.docs.map((doc) => ReviewModel.fromFirestore(doc)).toList();
//   } catch (e) {
//     print("Firestore 오류: $e");
//     return dummyReviews.map((r) => ReviewModel.fromJson(r)).toList();
//   }
// }

// class CelpingHome extends ConsumerWidget {
//   const CelpingHome({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Scaffold(
//       appBar: buildAppBar(), // ✅ 상단 앱바
//       body: buildBody(ref), // ✅ 메인 바디
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {}, // 질문 추가 기능 추가 가능
//         child: const Icon(Icons.add),
//       ),
//     );
//   }

//   /// ✅ 상단 앱 바
//   AppBar buildAppBar() {
//     return AppBar(
//       backgroundColor: Colors.white,
//       title: const Text(
//         "CELPING",
//         style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications_none, color: Colors.black),
//           onPressed: () {},
//         ),
//       ],
//       elevation: 0,
//     );
//   }

//   /// ✅ 메인 바디 (질문 리스트 & 전문가 리스트 & 리뷰 포함)
//   Widget buildBody(WidgetRef ref) {
//     return RefreshIndicator(
//       onRefresh: () async {
//         ref.refresh(questionProvider);
//         ref.refresh(expertProvider);
//         ref.refresh(reviewProvider);
//       },
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             buildSearchBar(), // ✅ 검색 바
//             buildCategoryChips(), // ✅ 카테고리 필터
//             buildQuestionList(ref), // ✅ 질문 리스트
//             buildBannerAd(), // ✅ 광고 배너
//             buildPopularExperts(ref), // ✅ 인기 전문가 리스트
//             buildRealTimeReviews(ref), // ✅ 실시간 리뷰 리스트
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 검색 바 UI
//   Widget buildSearchBar() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: TextField(
//         decoration: InputDecoration(
//           hintText: "어떤 것이 궁금하세요?",
//           prefixIcon: const Icon(Icons.search),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: BorderSide.none,
//           ),
//           filled: true,
//           fillColor: Colors.grey[200],
//         ),
//       ),
//     );
//   }

//   /// ✅ 카테고리 필터 UI
//   Widget buildCategoryChips() {
//     final categories = ["자기계발", "투자", "부업", "전체보기"];
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Wrap(
//         spacing: 10,
//         children:
//             categories.map((category) => Chip(label: Text(category))).toList(),
//       ),
//     );
//   }

//   /// ✅ Firestore에서 질문 리스트 불러오기 (없으면 더미 데이터 사용)
//   Widget buildQuestionList(WidgetRef ref) {
//     final questionsAsync = ref.watch(questionProvider);

//     return questionsAsync.when(
//       data: (questions) {
//         return ListView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: questions.length,
//           itemBuilder: (context, index) {
//             var question = questions[index];
//             return buildQuestionItem(question);
//           },
//         );
//       },
//       loading: () => buildLoadingIndicator(),
//       error: (_, __) => const Text("질문을 불러오는 중 오류 발생"),
//     );
//   }

//   /// ✅ 개별 질문 아이템
//   Widget buildQuestionItem(QuestionModel question) {
//     return ListTile(
//       title: Text(question.title, overflow: TextOverflow.ellipsis),
//       subtitle: Text("귀염수다 · ${question.createdAt.hour}시간 전"),
//       trailing: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("${question.likes}"),
//           const Icon(Icons.chat_bubble_outline),
//         ],
//       ),
//     );
//   }

//   /// ✅ 광고 배너 UI
//   Widget buildBannerAd() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.blueAccent,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: const [
//             Text(
//               "CELPING REQUEST",
//               style: TextStyle(
//                   fontSize: 18,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold),
//             ),
//             Icon(Icons.arrow_forward, color: Colors.white),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ Firestore에서 전문가 리스트 불러오기 (없으면 더미 데이터 사용)
//   Widget buildPopularExperts(WidgetRef ref) {
//     final expertsAsync = ref.watch(expertProvider);

//     return expertsAsync.when(
//       data: (experts) {
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text("지금 인기 있는 전문가",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               const SizedBox(height: 10),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children:
//                       experts.map((expert) => buildExpertCard(expert)).toList(),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//       loading: () => buildLoadingIndicator(),
//       error: (_, __) => const Text("전문가 목록 불러오기 실패"),
//     );
//   }

//   /// ✅ 개별 전문가 카드
//   Widget buildExpertCard(ExpertModel expert) {
//     return Padding(
//       padding: const EdgeInsets.only(right: 10),
//       child: Container(
//         width: 150,
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const CircleAvatar(radius: 25, backgroundColor: Colors.grey),
//             const SizedBox(height: 5),
//             Text(expert.name,
//                 style:
//                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             Row(
//               children: [
//                 const Icon(Icons.star, color: Colors.orange, size: 18),
//                 const SizedBox(width: 5),
//                 Text("${expert.reviews}개 상담",
//                     style: const TextStyle(fontSize: 14)),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ Firestore에서 실시간 리뷰 리스트 불러오기 (없으면 더미 데이터 사용)
//   Widget buildRealTimeReviews(WidgetRef ref) {
//     final reviewsAsync = ref.watch(reviewProvider);

//     return reviewsAsync.when(
//       data: (reviews) {
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text("실시간 리뷰",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               const SizedBox(height: 10),
//               ...reviews.map((review) => Text(review.content)).toList(),
//             ],
//           ),
//         );
//       },
//       loading: () => buildLoadingIndicator(),
//       error: (_, __) => const Text("리뷰 목록 불러오기 실패"),
//     );
//   }

//   /// ✅ 로딩 인디케이터
//   Widget buildLoadingIndicator() {
//     return const Padding(
//       padding: EdgeInsets.all(10),
//       child: Center(child: CircularProgressIndicator()),
//     );
//   }
// }

// // final questionProvider = StateNotifierProvider<QuestionNotifier, List<String>>(
// //   (ref) => QuestionNotifier(),
// // );

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   /// ✅ Firestore에서 질문 가져오기 (없으면 더미 데이터 사용)
// //   Future<List<QuestionModel>> getQuestions() async {
// //     QuerySnapshot snapshot =
// //         await FirebaseFirestore.instance.collection('questions').get();

// //     if (snapshot.docs.isEmpty) {
// //       return dummyQuestions.map((q) => QuestionModel.fromJson(q)).toList();
// //     }

// //     return snapshot.docs
// //         .map((doc) => QuestionModel.fromFirestore(doc))
// //         .toList();
// //   }

// //   /// ✅ Firestore에서 전문가 가져오기 (없으면 더미 데이터 사용)
// //   Future<List<ExpertModel>> getExperts() async {
// //     QuerySnapshot snapshot =
// //         await FirebaseFirestore.instance.collection('experts').get();

// //     if (snapshot.docs.isEmpty) {
// //       return dummyExperts.map((e) => ExpertModel.fromJson(e)).toList();
// //     }

// //     return snapshot.docs.map((doc) => ExpertModel.fromFirestore(doc)).toList();
// //   }

// //   /// ✅ Firestore에서 리뷰 가져오기 (없으면 더미 데이터 사용)
// //   Future<List<ReviewModel>> getReviews() async {
// //     QuerySnapshot snapshot =
// //         await FirebaseFirestore.instance.collection('reviews').get();

// //     if (snapshot.docs.isEmpty) {
// //       return dummyReviews.map((r) => ReviewModel.fromJson(r)).toList();
// //     }

// //     return snapshot.docs.map((doc) => ReviewModel.fromFirestore(doc)).toList();
// //   }

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final questions = ref.watch(questionProvider);
// //     final questionNotifier = ref.read(questionProvider.notifier);

// //     return Scaffold(
// //       appBar: buildAppBar(),
// //       body: buildBody(questions, questionNotifier),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () => questionNotifier.addQuestion("새로운 질문 예시"),
// //         child: Icon(Icons.add),
// //       ),
// //     );
// //   }

// //   // ✅ 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.blueAccent,
// //       title: const Text("CELPING"),
// //       actions: [
// //         IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
// //       ],
// //     );
// //   }

// //   // ✅ 바디 구성 (Firestore 연동 포함)
// //   Widget buildBody(List<String> questions, QuestionNotifier questionNotifier) {
// //     return RefreshIndicator(
// //       onRefresh: questionNotifier.refreshQuestions,
// //       child: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             buildSearchBar(),
// //             buildCategoryChips(),
// //             buildQuestionList(questions, questionNotifier),
// //             buildBanner(),
// //             buildPopularExperts(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 검색 바
// //   Widget buildSearchBar() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: TextField(
// //         decoration: InputDecoration(
// //           hintText: "어떤 것이 궁금하세요?",
// //           prefixIcon: const Icon(Icons.search),
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(10),
// //           ),
// //           filled: true,
// //           fillColor: Colors.grey[200],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 카테고리 필터 Chips
// //   Widget buildCategoryChips() {
// //     final categories = ["자기계발", "투자", "부업", "전체보기"];
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 10),
// //       child: Wrap(
// //         spacing: 10,
// //         children:
// //             categories.map((category) => Chip(label: Text(category))).toList(),
// //       ),
// //     );
// //   }

// //   // ✅ Firestore에서 질문 리스트 불러오기
// //   Widget buildQuestionList(
// //       List<String> questions, QuestionNotifier questionNotifier) {
// //     return StreamBuilder<QuerySnapshot>(
// //       stream: FirebaseFirestore.instance.collection('questions').snapshots(),
// //       builder: (context, snapshot) {
// //         if (!snapshot.hasData) {
// //           return buildLoadingIndicator();
// //         }

// //         var questionDocs = snapshot.data!.docs;
// //         return ListView.builder(
// //           shrinkWrap: true,
// //           physics: const NeverScrollableScrollPhysics(),
// //           itemCount: questionDocs.length,
// //           itemBuilder: (context, index) {
// //             var questionData = questionDocs[index];
// //             return buildQuestionItem(questionData["title"]);
// //           },
// //         );
// //       },
// //     );
// //   }

// //   // ✅ 개별 질문 아이템
// //   Widget buildQuestionItem(String title) {
// //     return ListTile(
// //       title: Text(title, overflow: TextOverflow.ellipsis),
// //       subtitle: Text("귀염수다 · ${DateTime.now().hour}시간 전"),
// //       trailing: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           const Text("25"),
// //           const Icon(Icons.chat_bubble_outline),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ Firestore에서 인기 전문가 리스트 불러오기
// //   Widget buildPopularExperts() {
// //     return StreamBuilder<QuerySnapshot>(
// //       stream: FirebaseFirestore.instance.collection('experts').snapshots(),
// //       builder: (context, snapshot) {
// //         if (!snapshot.hasData) {
// //           return buildLoadingIndicator();
// //         }

// //         var expertDocs = snapshot.data!.docs;
// //         return Padding(
// //           padding: const EdgeInsets.all(10),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const Text("지금 인기 있는 전문가",
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //               const SizedBox(height: 10),
// //               SingleChildScrollView(
// //                 scrollDirection: Axis.horizontal,
// //                 child: Row(
// //                   children: expertDocs.map((doc) {
// //                     var expert = ExpertModel.fromFirestore(doc);
// //                     return buildExpertCard(expert.name, expert.reviews);
// //                     // return buildExpertCard(doc["name"], doc["reviews"]);
// //                   }).toList(),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   // ✅ 개별 전문가 카드
// //   Widget buildExpertCard(String name, int reviews) {
// //     return Padding(
// //       padding: const EdgeInsets.only(right: 10),
// //       child: Container(
// //         width: 150,
// //         padding: const EdgeInsets.all(10),
// //         decoration: BoxDecoration(
// //           borderRadius: BorderRadius.circular(10),
// //           color: Colors.white,
// //           boxShadow: [
// //             BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const CircleAvatar(radius: 25, backgroundColor: Colors.grey),
// //             const SizedBox(height: 5),
// //             Text(name,
// //                 style:
// //                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             Row(
// //               children: [
// //                 const Icon(Icons.star, color: Colors.orange, size: 18),
// //                 const SizedBox(width: 5),
// //                 Text("$reviews개 상담", style: const TextStyle(fontSize: 14)),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 배너
// //   Widget buildBanner() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Container(
// //         width: double.infinity,
// //         height: 100,
// //         decoration: BoxDecoration(
// //           color: Colors.blue,
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         alignment: Alignment.center,
// //         child: const Text(
// //           "CELPING REQUEST",
// //           style: TextStyle(
// //               color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 로딩 인디케이터
// //   Widget buildLoadingIndicator() {
// //     return const Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Center(child: CircularProgressIndicator()),
// //     );
// //   }
// // }

// /// ✅ Firestore와 상태 관리를 위한 Notifier
// class QuestionNotifier extends StateNotifier<List<String>> {
//   QuestionNotifier() : super([]) {
//     fetchQuestions();
//   }

//   /// Firestore에서 질문 목록 가져오기
//   Future<void> fetchQuestions() async {
//     QuerySnapshot querySnapshot =
//         await FirebaseFirestore.instance.collection('questions').get();
//     state = querySnapshot.docs.map((doc) => doc["title"] as String).toList();
//   }

//   /// Firestore에 새로운 질문 추가
//   Future<void> addQuestion(String title) async {
//     await FirebaseFirestore.instance.collection('questions').add({
//       "title": title,
//       "createdAt": FieldValue.serverTimestamp(),
//     });
//     fetchQuestions(); // 데이터 갱신
//   }

//   /// 새로고침 시 데이터 다시 불러오기
//   Future<void> refreshQuestions() async {
//     await fetchQuestions();
//   }

//   /// 추가 데이터 가져오기 (무한 스크롤 대응 가능)
//   Future<void> fetchMoreQuestions() async {
//     // Firestore Pagination 적용 가능
//   }
// }

// /// ✅ 질문 모델
// class QuestionModel {
//   final String id;
//   final String title;
//   final DateTime createdAt;
//   final int likes;

//   QuestionModel({
//     required this.id,
//     required this.title,
//     required this.createdAt,
//     required this.likes,
//   });

//   // Firestore 데이터를 QuestionModel 객체로 변환
//   factory QuestionModel.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//     return QuestionModel(
//       id: doc.id,
//       title: data['title'] ?? '제목 없음',
//       createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
//       likes: data['likes'] ?? 0,
//     );
//   }

//   // 더미 데이터용 JSON 변환
//   factory QuestionModel.fromJson(Map<String, dynamic> json) {
//     return QuestionModel(
//       id: json['id'],
//       title: json['title'],
//       createdAt: DateTime.parse(json['createdAt']),
//       likes: json['likes'],
//     );
//   }

//   // Firestore에 저장할 데이터 변환
//   Map<String, dynamic> toFirestore() {
//     return {
//       'title': title,
//       'createdAt': FieldValue.serverTimestamp(),
//       'likes': likes,
//     };
//   }
// }

// /// ✅ 전문가 모델
// class ExpertModel {
//   final String id;
//   final String name;
//   final int reviews;
//   final double rating;
//   final String category;

//   ExpertModel({
//     required this.id,
//     required this.name,
//     required this.reviews,
//     required this.rating,
//     required this.category,
//   });

//   // Firestore 데이터를 ExpertModel 객체로 변환
//   factory ExpertModel.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//     return ExpertModel(
//       id: doc.id,
//       name: data['name'] ?? '이름 없음',
//       reviews: data['reviews'] ?? 0,
//       rating: (data['rating'] as num?)?.toDouble() ?? 5.0,
//       category: data['category'] ?? '분류 없음',
//     );
//   }

//   // 더미 데이터용 JSON 변환
//   factory ExpertModel.fromJson(Map<String, dynamic> json) {
//     return ExpertModel(
//       id: json['id'],
//       name: json['name'],
//       reviews: json['reviews'],
//       rating: json['rating'].toDouble(),
//       category: json['category'],
//     );
//   }
// }

// /// ✅ 리뷰 모델
// class ReviewModel {
//   final String id;
//   final String reviewer;
//   final String content;
//   final double rating;
//   final String category;

//   ReviewModel({
//     required this.id,
//     required this.reviewer,
//     required this.content,
//     required this.rating,
//     required this.category,
//   });

//   // Firestore 데이터를 ReviewModel 객체로 변환
//   factory ReviewModel.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//     return ReviewModel(
//       id: doc.id,
//       reviewer: data['reviewer'] ?? '익명',
//       content: data['content'] ?? '리뷰 내용 없음',
//       rating: (data['rating'] as num?)?.toDouble() ?? 5.0,
//       category: data['category'] ?? '일반',
//     );
//   }

//   // 더미 데이터용 JSON 변환
//   factory ReviewModel.fromJson(Map<String, dynamic> json) {
//     return ReviewModel(
//       id: json['id'],
//       reviewer: json['reviewer'],
//       content: json['content'],
//       rating: json['rating'].toDouble(),
//       category: json['category'],
//     );
//   }
// }

// /// ✅ 더미 질문 데이터
// List<Map<String, dynamic>> dummyQuestions = [
//   {
//     "id": "q1",
//     "title": "퇴근 후 자기계발 방법 추천해주세요!",
//     "createdAt": "2025-02-01T12:00:00Z",
//     "likes": 25
//   },
//   {
//     "id": "q2",
//     "title": "부업으로 수익을 올리는 방법이 궁금합니다.",
//     "createdAt": "2025-02-02T15:30:00Z",
//     "likes": 46
//   },
// ];

// /// ✅ 더미 전문가 데이터
// List<Map<String, dynamic>> dummyExperts = [
//   {
//     "id": "e1",
//     "name": "수미영어",
//     "reviews": 467,
//     "rating": 5.0,
//     "category": "영어 교육"
//   },
//   {
//     "id": "e2",
//     "name": "길’s 잉글리쉬",
//     "reviews": 250,
//     "rating": 5.0,
//     "category": "영어 교육"
//   },
// ];

// /// ✅ 더미 리뷰 데이터
// List<Map<String, dynamic>> dummyReviews = [
//   {
//     "id": "r1",
//     "reviewer": "김철수",
//     "content": "출퇴근 10분 중국어! 반신반의로 시작했지만 너무 좋았어요.",
//     "rating": 5.0,
//     "category": "중국어"
//   },
//   {
//     "id": "r2",
//     "reviewer": "박영희",
//     "content": "영어 회화가 많이 늘었어요! 적극 추천합니다.",
//     "rating": 4.8,
//     "category": "영어"
//   },
// ];

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final questions = ref.watch(questionProvider);
// //     final questionNotifier = ref.read(questionProvider.notifier);

// //     return Scaffold(
// //       appBar: buildAppBar(),
// //       body: buildBody(questions, questionNotifier),
// //     );
// //   }

// //   // ✅ 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.blueAccent,
// //       title: const Text("CELPING"),
// //       actions: [
// //         IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
// //       ],
// //     );
// //   }

// //   // ✅ 바디 구성 (이미지 UI 포함)
// //   Widget buildBody(List<String> questions, QuestionNotifier questionNotifier) {
// //     return RefreshIndicator(
// //       onRefresh: questionNotifier.refreshQuestions,
// //       child: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             buildSearchBar(),
// //             buildCategoryChips(),
// //             buildQuestionList(questions, questionNotifier),
// //             buildBanner(),
// //             buildPopularExperts(),
// //             buildLiveReviews(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 검색 바
// //   Widget buildSearchBar() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: TextField(
// //         decoration: InputDecoration(
// //           hintText: "어떤 것이 궁금하세요?",
// //           prefixIcon: const Icon(Icons.search),
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(10),
// //           ),
// //           filled: true,
// //           fillColor: Colors.grey[200],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 카테고리 필터 Chips
// //   Widget buildCategoryChips() {
// //     final categories = ["자기계발", "투자", "부업", "전체보기"];
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 10),
// //       child: Wrap(
// //         spacing: 10,
// //         children:
// //             categories.map((category) => Chip(label: Text(category))).toList(),
// //       ),
// //     );
// //   }

// //   // ✅ 질문 리스트
// //   Widget buildQuestionList(
// //       List<String> questions, QuestionNotifier questionNotifier) {
// //     return ListView.builder(
// //       shrinkWrap: true,
// //       physics: const NeverScrollableScrollPhysics(),
// //       itemCount: questions.length + 1,
// //       itemBuilder: (context, index) {
// //         if (index == questions.length) {
// //           questionNotifier.fetchMoreQuestions();
// //           return buildLoadingIndicator();
// //         }
// //         return buildQuestionItem(questions[index]);
// //       },
// //     );
// //   }

// //   // ✅ 개별 질문 아이템
// //   Widget buildQuestionItem(String title) {
// //     return ListTile(
// //       title: Text(title, overflow: TextOverflow.ellipsis),
// //       subtitle: Text("귀염수다 · ${DateTime.now().hour}시간 전"),
// //       trailing: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           const Text("25"),
// //           const Icon(Icons.chat_bubble_outline),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 배너
// //   Widget buildBanner() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Container(
// //         width: double.infinity,
// //         height: 100,
// //         decoration: BoxDecoration(
// //           color: Colors.blue,
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         alignment: Alignment.center,
// //         child: const Text(
// //           "CELPING REQUEST",
// //           style: TextStyle(
// //               color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 인기 있는 전문가 리스트
// //   Widget buildPopularExperts() {
// //     final experts = [
// //       {"name": "수미영어", "reviews": 46},
// //       {"name": "킴's 잉글리쉬", "reviews": 250},
// //     ];

// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("지금 인기 있는 전문가",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           SingleChildScrollView(
// //             scrollDirection: Axis.horizontal,
// //             child: Row(
// //               children: experts
// //                   .map((expert) => buildExpertCard(expert["name"]!.toString(),
// //                       int.parse(expert["reviews"]!.toString())))
// //                   .toList(),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 개별 전문가 카드
// //   Widget buildExpertCard(String name, int reviews) {
// //     return Padding(
// //       padding: const EdgeInsets.only(right: 10),
// //       child: Container(
// //         width: 150,
// //         padding: const EdgeInsets.all(10),
// //         decoration: BoxDecoration(
// //           borderRadius: BorderRadius.circular(10),
// //           color: Colors.white,
// //           boxShadow: [
// //             BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const CircleAvatar(radius: 25, backgroundColor: Colors.grey),
// //             const SizedBox(height: 5),
// //             Text(name,
// //                 style:
// //                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             Row(
// //               children: [
// //                 const Icon(Icons.star, color: Colors.orange, size: 18),
// //                 const SizedBox(width: 5),
// //                 Text("$reviews개 상담", style: const TextStyle(fontSize: 14)),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ✅ 실시간 리뷰 리스트
// //   Widget buildLiveReviews() {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const Text("실시간 리뷰",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //           const SizedBox(height: 10),
// //           buildReviewCard("혜영중국어", "출퇴근 10분 중국어. 반신반의로 배우기 시작했지만…", 5),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 개별 리뷰 카드
// //   Widget buildReviewCard(String author, String content, int rating) {
// //     return Container(
// //       padding: const EdgeInsets.all(10),
// //       decoration: BoxDecoration(
// //         borderRadius: BorderRadius.circular(10),
// //         color: Colors.white,
// //         boxShadow: [
// //           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               const CircleAvatar(radius: 20, backgroundColor: Colors.grey),
// //               const SizedBox(width: 10),
// //               Text(author,
// //                   style: const TextStyle(
// //                       fontSize: 16, fontWeight: FontWeight.bold)),
// //             ],
// //           ),
// //           const SizedBox(height: 5),
// //           Row(
// //             children: List.generate(5, (index) {
// //               return Icon(
// //                 Icons.star,
// //                 color: index < rating ? Colors.orange : Colors.grey,
// //                 size: 18,
// //               );
// //             }),
// //           ),
// //           const SizedBox(height: 5),
// //           Text(content,
// //               style: const TextStyle(fontSize: 14),
// //               maxLines: 2,
// //               overflow: TextOverflow.ellipsis),
// //         ],
// //       ),
// //     );
// //   }

// //   // ✅ 로딩 인디케이터 (무한 스크롤 시)
// //   Widget buildLoadingIndicator() {
// //     return const Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Center(child: CircularProgressIndicator()),
// //     );
// //   }
// // }

// // class CelpingHome extends ConsumerWidget {
// //   const CelpingHome({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final questions = ref.watch(questionProvider);
// //     final questionNotifier = ref.read(questionProvider.notifier);

// //     return Scaffold(
// //       appBar: buildAppBar(),
// //       body: RefreshIndicator(
// //         onRefresh: questionNotifier.refreshQuestions,
// //         child: ListView.builder(
// //           itemCount: questions.length + 1, // 로딩 인디케이터 추가
// //           itemBuilder: (context, index) {
// //             if (index == questions.length) {
// //               questionNotifier.fetchMoreQuestions();
// //               return buildLoadingIndicator();
// //             }
// //             return buildQuestionItem(questions[index]);
// //           },
// //         ),
// //       ),
// //     );
// //   }

// //   // 상단 앱 바
// //   AppBar buildAppBar() {
// //     return AppBar(
// //       backgroundColor: Colors.blueAccent,
// //       title: Text("CELPING"),
// //       actions: [
// //         IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
// //       ],
// //     );
// //   }

// //   // 개별 질문 아이템
// //   Widget buildQuestionItem(String title) {
// //     return ListTile(
// //       title: Text(title, overflow: TextOverflow.ellipsis),
// //       subtitle: Text("귀염수다 · ${DateTime.now().hour}시간 전"),
// //       trailing: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Text("25"),
// //           Icon(Icons.chat_bubble_outline),
// //         ],
// //       ),
// //     );
// //   }

// //   // 로딩 인디케이터 (무한 스크롤 시)
// //   Widget buildLoadingIndicator() {
// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Center(
// //         child: CircularProgressIndicator(),
// //       ),
// //     );
// //   }
// // }
