// class ReviewModel {
//   final String id;
//   final String mentorId;
//   final String sessionId; // 🔹 세션 ID
//   final String reviewerName;
//   final String content;
//   final double rating;
//   final DateTime createdAt; // 🔹 리뷰 작성 날짜
//   final DateTime updatedAt; // 🔹 리뷰 수정 날짜

//   ReviewModel({
//     required this.id,
//     required this.mentorId,
//     required this.sessionId,
//     required this.reviewerName,
//     required this.content,
//     required this.rating,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   /// **📌 JSON 변환 (fromJson)**
//   factory ReviewModel.fromJson(Map<String, dynamic> json) {
//     return ReviewModel(
//       id: json['id'],
//       mentorId: json['mentor_id'],
//       sessionId: json['session_id'],
//       reviewerName: json['reviewer_name'],
//       content: json['content'],
//       rating: (json['rating'] as num).toDouble(),
//       createdAt: DateTime.parse(json['created_at']), // 🔹 작성 날짜 파싱
//       updatedAt: DateTime.parse(json['updated_at']), // 🔹 수정 날짜 파싱
//     );
//   }

//   /// **📌 JSON 변환 (toJson)**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'mentor_id': mentorId,
//       'session_id': sessionId,
//       'reviewer_name': reviewerName,
//       'content': content,
//       'rating': rating,
//       'created_at': createdAt.toIso8601String(), // 🔹 작성 날짜 포맷
//       'updated_at': updatedAt.toIso8601String(), // 🔹 수정 날짜 포맷
//     };
//   }
// }

// // class ReviewModel {
// //   final String id;
// //   final String mentorId;
// //   final String reviewerName;
// //   final String content;
// //   final double rating;

// //   ReviewModel({
// //     required this.id,
// //     required this.mentorId,
// //     required this.reviewerName,
// //     required this.content,
// //     required this.rating,
// //   });

// //   factory ReviewModel.fromJson(Map<String, dynamic> json) {
// //     return ReviewModel(
// //       id: json['id'],
// //       mentorId: json['mentor_id'],
// //       reviewerName: json['reviewer_name'],
// //       content: json['content'],
// //       rating: (json['rating'] as num).toDouble(),
// //     );
// //   }
// // }
