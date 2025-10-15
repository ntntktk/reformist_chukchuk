// import 'dart:convert';

// /// **📌 CoffeeChatSession 모델**
// class CoffeeChatSession {
//   final String id;
//   final int duration;
//   final String startTime;
//   final String mentorId;
//   final String menteeId;
//   final String status; // ✅ 추가

//   CoffeeChatSession({
//     required this.id,
//     required this.duration,
//     required this.startTime,
//     required this.mentorId,
//     required this.menteeId,
//     required this.status, // ✅ 추가
//   });

//   /// **✅ JSON → 객체 변환 (fromJson)**
//   factory CoffeeChatSession.fromJson(Map<String, dynamic> json) {
//     return CoffeeChatSession(
//       id: json['id'] as String,
//       duration: json['duration'] as int,
//       startTime: json['start_time'] as String,
//       mentorId: json['mentor_id'] as String,
//       menteeId: json['mentee_id'] as String,
//       status: json['status'] as String, // ✅ 추가
//     );
//   }

//   /// **✅ 객체 → JSON 변환 (toJson)**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'duration': duration,
//       'start_time': startTime,
//       'mentor_id': mentorId,
//       'mentee_id': menteeId,
//       'status': status, // ✅ 추가
//     };
//   }

//   /// **✅ JSON 문자열 → 객체 변환**
//   static CoffeeChatSession fromJsonString(String jsonString) {
//     return CoffeeChatSession.fromJson(jsonDecode(jsonString));
//   }

//   /// **✅ 객체 → JSON 문자열 변환**
//   String toJsonString() {
//     return jsonEncode(toJson());
//   }
// }

// // class CoffeeChatSession {
// //   final String id;
// //   final int duration;
// //   final String startTime;
// //   final String mentorId; // ✅ 추가
// //   final String menteeId; // ✅ 추가

// //   CoffeeChatSession({
// //     required this.id,
// //     required this.duration,
// //     required this.startTime,
// //     required this.mentorId, // ✅ 추가
// //     required this.menteeId, // ✅ 추가
// //   });

// //   /// **✅ JSON → 객체 변환 (fromJson)**
// //   factory CoffeeChatSession.fromJson(Map<String, dynamic> json) {
// //     return CoffeeChatSession(
// //       id: json['id'] as String,
// //       duration: json['duration'] as int,
// //       startTime: json['start_time'] as String,
// //       mentorId: json['mentor_id'] as String, // ✅ 추가
// //       menteeId: json['mentee_id'] as String, // ✅ 추가
// //     );
// //   }

// //   /// **✅ 객체 → JSON 변환 (toJson)**
// //   Map<String, dynamic> toJson() {
// //     return {
// //       'id': id,
// //       'duration': duration,
// //       'start_time': startTime,
// //       'mentor_id': mentorId, // ✅ 추가
// //       'mentee_id': menteeId, // ✅ 추가
// //     };
// //   }

// //   /// **✅ JSON 문자열 → 객체 변환**
// //   static CoffeeChatSession fromJsonString(String jsonString) {
// //     return CoffeeChatSession.fromJson(jsonDecode(jsonString));
// //   }

// //   /// **✅ 객체 → JSON 문자열 변환**
// //   String toJsonString() {
// //     return jsonEncode(toJson());
// //   }
// // }

// // class CoffeeChatSession {
// //   final String id;
// //   final int duration;
// //   final String startTime;

// //   CoffeeChatSession({
// //     required this.id,
// //     required this.duration,
// //     required this.startTime,
// //   });

// //   /// **✅ JSON → 객체 변환 (fromJson)**
// //   factory CoffeeChatSession.fromJson(Map<String, dynamic> json) {
// //     return CoffeeChatSession(
// //       id: json['id'] as String,
// //       duration: json['duration'] as int,
// //       startTime: json['start_time'] as String,
// //     );
// //   }

// //   /// **✅ 객체 → JSON 변환 (toJson)**
// //   Map<String, dynamic> toJson() {
// //     return {
// //       'id': id,
// //       'duration': duration,
// //       'start_time': startTime,
// //     };
// //   }

// //   /// **✅ JSON 문자열 → 객체 변환**
// //   static CoffeeChatSession fromJsonString(String jsonString) {
// //     return CoffeeChatSession.fromJson(jsonDecode(jsonString));
// //   }

// //   /// **✅ 객체 → JSON 문자열 변환**
// //   String toJsonString() {
// //     return jsonEncode(toJson());
// //   }
// // }
