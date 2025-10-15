// class ReviewModel {
//   final String id;
//   final String mentorId;
//   final String sessionId; // 🔹 세션 ID
//   final String reviewerId; // 🔹 리뷰어 ID
//   final String reviewerName;
//   final String company; // 🔹 추가됨 (리뷰어의 회사)
//   final String jobTitle; // 🔹 추가됨 (리뷰어의 직무)
//   final int sessionDuration; // 🔹 추가됨 (멘토링 세션 시간)
//   final String content;
//   final double rating;
//   final DateTime createdAt; // 🔹 리뷰 작성 날짜
//   final DateTime updatedAt; // 🔹 리뷰 수정 날짜

//   ReviewModel({
//     required this.id,
//     required this.mentorId,
//     required this.sessionId,
//     required this.reviewerId,
//     required this.reviewerName,
//     required this.company, // 🔹 추가됨
//     required this.jobTitle, // 🔹 추가됨
//     required this.sessionDuration, // 🔹 추가됨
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
//       reviewerId: json['reviewer_id'],
//       reviewerName: json['reviewer_name'],
//       company: json['company'] ?? '', // 🔹 기본값 빈 문자열 처리
//       jobTitle: json['job_title'] ?? '', // 🔹 기본값 빈 문자열 처리
//       sessionDuration: json['session_duration'] ?? 0, // 🔹 기본값 0 처리
//       content: json['content'],
//       rating: (json['rating'] as num).toDouble(),
//       createdAt: DateTime.parse(json['created_at']),
//       updatedAt: DateTime.parse(json['updated_at']),
//     );
//   }

//   /// **📌 JSON 변환 (toJson)**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'mentor_id': mentorId,
//       'session_id': sessionId,
//       'reviewer_id': reviewerId,
//       'reviewer_name': reviewerName,
//       'company': company, // 🔹 추가됨
//       'job_title': jobTitle, // 🔹 추가됨
//       'session_duration': sessionDuration, // 🔹 추가됨
//       'content': content,
//       'rating': rating,
//       'created_at': createdAt.toIso8601String(),
//       'updated_at': updatedAt.toIso8601String(),
//     };
//   }
// }
