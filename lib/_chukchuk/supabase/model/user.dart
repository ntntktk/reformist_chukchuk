// import 'package:logger/logger.dart';

// class UserModel {
//   final String id;
//   final String email;
//   final String? fullName;
//   final String? avatarUrl;
//   final String? role;
//   final String? token;
//   final String? accessToken; // ✅ JWT 토큰 필드 추가
//   final String? refreshToken; // ✅ JWT 토큰 필드 추가

//   UserModel({
//     required this.id,
//     required this.email,
//     this.fullName,
//     this.avatarUrl,
//     this.role,
//     this.token,
//     this.accessToken, // ✅ JWT 토큰 필드 추가
//     this.refreshToken, // ✅ JWT 토큰 필드 추가
//   });

//   /// **📌 JSON에서 객체로 변환**
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     Logger().d("🔥 UserModel.fromJson: $json");
//     return UserModel(
//       id: json['id'] ?? '',
//       email: json['email'] ?? '',
//       fullName: json['full_name'],
//       avatarUrl: json['avatar_url'],
//       role: json['role'],
//       token: json['token'], // 로그인 시 토큰 포함
//       accessToken: json['access_token'], // ✅ JWT 토큰 필드 추가
//       refreshToken: json['refresh_token'], // ✅ JWT 토큰 필드 추가
//     );
//   }

//   /// **📌 객체를 JSON으로 변환**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'email': email,
//       'full_name': fullName,
//       'avatar_url': avatarUrl,
//       'role': role,
//       'token': token,
//       'access_token': accessToken, // ✅ JWT 토큰 필드 추가
//       'refresh_token': refreshToken, // ✅ JWT 토큰 필드 추가
//     };
//   }

//   /// **📌 `copyWith()` 추가: 토큰을 별도로 설정 가능하도록 함**
//   UserModel copyWith({
//     String? id,
//     String? email,
//     String? fullName,
//     String? avatarUrl,
//     String? role,
//     String? accessToken,
//     String? refreshToken,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//   }) {
//     return UserModel(
//       id: id ?? this.id,
//       email: email ?? this.email,
//       fullName: fullName ?? this.fullName,
//       avatarUrl: avatarUrl ?? this.avatarUrl,
//       role: role ?? this.role, // ✅ 역할도 유지
//       accessToken: accessToken ?? this.accessToken,
//       refreshToken: refreshToken ?? this.refreshToken,
//     );
//   }
// }
