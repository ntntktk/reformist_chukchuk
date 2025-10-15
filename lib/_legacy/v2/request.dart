// class RequestModel {
//   final String? id; // ✅ 선택적 필드로 변경
//   final String userId;
//   final String mentorId;
//   final String category;
//   final String details;
//   final String status;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final String? date; // ✅ 요청 날짜 추가
//   final String? time; // ✅ 요청 시간 추가

//   RequestModel({
//     this.id, // ✅ 선택적 필드로 변경
//     required this.userId,
//     required this.mentorId,
//     required this.category,
//     required this.details,
//     this.status = 'pending', // ✅ 기본값 설정
//     this.date, // ✅ 추가
//     this.time, // ✅ 추가
//     DateTime? createdAt, // ✅ 선택적 필드
//     DateTime? updatedAt,
//   })  : createdAt = createdAt ?? DateTime.now(), // ✅ 기본값 설정
//         updatedAt = updatedAt ?? DateTime.now(); // ✅ 기본값 설정

//   /// **✅ JSON → RequestModel 변환**
//   factory RequestModel.fromJson(Map<String, dynamic> json) {
//     return RequestModel(
//       id: json['id'], // ✅ nullable 허용
//       userId: json['user_id'] ?? '', // ❗ null 방지
//       mentorId: json['mentor_id'] ?? '', // ❗ null 방지
//       category: json['category'] ?? '기타', // 기본값 설정
//       details: json['details'] ?? '세부 내용 없음', // 기본값 설정
//       status: json['status'] ?? 'pending', // 기본값 설정
//       date: json['date'], // ✅ 추가
//       time: json['time'], // ✅ 추가
//       createdAt: json['created_at'] != null
//           ? DateTime.parse(json['created_at'])
//           : DateTime.now(), // ✅ null 체크 및 기본값
//       updatedAt: json['updated_at'] != null
//           ? DateTime.parse(json['updated_at'])
//           : DateTime.now(), // ✅ null 체크 및 기본값
//     );
//   }

//   /// **✅ RequestModel → JSON 변환**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id, // null 가능
//       'user_id': userId,
//       'mentor_id': mentorId,
//       'category': category,
//       'details': details,
//       'status': status,
//       'date': date, // ✅ 추가
//       'time': time, // ✅ 추가
//       'created_at': createdAt.toIso8601String(),
//       'updated_at': updatedAt.toIso8601String(),
//     };
//   }

//   /// **✅ 빈 요청서 생성 (기본값)**
//   factory RequestModel.empty() {
//     return RequestModel(
//       userId: '',
//       mentorId: '',
//       category: '기타',
//       details: '세부 내용 없음',
//     );
//   }
// }
