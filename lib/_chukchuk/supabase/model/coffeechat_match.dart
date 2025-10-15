// import 'dart:convert';

// /// **📌 CoffeeChatMatch 모델**
// class CoffeeChatMatch {
//   final String id;
//   final String menteeId;
//   final String mentorId;
//   final String requestedTime;
//   final String status; // 'pending', 'accepted', 'rejected'

//   CoffeeChatMatch({
//     required this.id,
//     required this.menteeId,
//     required this.mentorId,
//     required this.requestedTime,
//     required this.status,
//   });

//   /// **✅ JSON → 객체 변환 (fromJson)**
//   factory CoffeeChatMatch.fromJson(Map<String, dynamic> json) {
//     return CoffeeChatMatch(
//       id: json['id'] as String,
//       menteeId: json['mentee_id'] as String,
//       mentorId: json['mentor_id'] as String,
//       requestedTime: json['requested_time'] as String,
//       status: json['status'] as String,
//     );
//   }

//   /// **✅ 객체 → JSON 변환 (toJson)**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'mentee_id': menteeId,
//       'mentor_id': mentorId,
//       'requested_time': requestedTime,
//       'status': status,
//     };
//   }

//   /// **✅ JSON 문자열 → 객체 변환**
//   static CoffeeChatMatch fromJsonString(String jsonString) {
//     return CoffeeChatMatch.fromJson(jsonDecode(jsonString));
//   }

//   /// **✅ 객체 → JSON 문자열 변환**
//   String toJsonString() {
//     return jsonEncode(toJson());
//   }
// }
