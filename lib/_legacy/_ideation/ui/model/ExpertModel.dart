// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:logger/logger.dart';

// class ExpertModel {
//   final String id;
//   final String userId;
//   final String name; // ✅ 추가됨

//   final String company;
//   final String jobTitle;
//   final int experience;
//   final String? education;
//   final List<String>? awards;
//   final List<String>? activities;
//   final List<String>? benefits;
//   final String? profileImage;
//   final double? rating; // 별점 추가 가능

//   ExpertModel({
//     required this.id,
//     required this.userId,
//     required this.name,
//     required this.company,
//     required this.jobTitle,
//     required this.experience,
//     this.education,
//     this.awards,
//     this.activities,
//     this.benefits,
//     this.profileImage,
//     this.rating,
//   });

//   /// ✅ **Firestore 또는 Supabase 문서에서 객체 변환**
//   factory ExpertModel.fromFirestore(DocumentSnapshot doc) {
//     final data = doc.data() as Map<String, dynamic>;
//     return ExpertModel(
//       id: doc.id,
//       userId: data['user_id'] ?? '',
//       name: data['name'] ?? '알 수 없음', // ✅ 추가됨
//       company: data['company'] ?? '',
//       jobTitle: data['job_title'] ?? '',
//       experience: data['experience'] ?? 0,
//       education: data['education'],
//       awards: List<String>.from(data['awards'] ?? []),
//       activities: List<String>.from(data['activities'] ?? []),
//       benefits: List<String>.from(data['benefits'] ?? []),
//       profileImage: data['profile_image'],
//       rating: (data['rating'] ?? 0).toDouble(),
//     );
//   }

//   /// ✅ **Supabase의 JSON 데이터를 `ExpertModel`로 변환**
//   factory ExpertModel.fromJson(Map<String, dynamic> json) {
//     Logger().i('ExpertModel.fromJson: $json');
//     return ExpertModel(
//       id: json['id'] ?? '',
//       userId: json['user_id'] ?? '',
//       name: json['name'] ?? '알 수 없음',
//       company: json['company'] ?? '',
//       jobTitle: json['job_title'] ?? '',
//       experience: json['experience'] ?? 0,
//       education: json['education'],
//       awards: json['awards'] != null ? List<String>.from(json['awards']) : [],
//       activities: json['activities'] != null
//           ? List<String>.from(json['activities'])
//           : [],
//       benefits:
//           json['benefits'] != null ? List<String>.from(json['benefits']) : [],
//       profileImage: json['profile_image'],
//       rating: (json['rating'] ?? 0).toDouble(),
//     );
//   }

//   /// ✅ **객체를 JSON으로 변환 (Supabase 업로드 용)**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'user_id': userId,
//       'name': name,
//       'company': company,
//       'job_title': jobTitle,
//       'experience': experience,
//       'education': education,
//       'awards': awards,
//       'activities': activities,
//       'benefits': benefits,
//       'profile_image': profileImage,
//       'rating': rating,
//     };
//   }
// }

// // class ExpertModel {
// //   final String id;
// //   final String name;
// //   final int reviews;

// //   ExpertModel({
// //     required this.id,
// //     required this.name,
// //     required this.reviews,
// //   });

// //   // Firestore 데이터를 ExpertModel 객체로 변환
// //   factory ExpertModel.fromFirestore(DocumentSnapshot doc) {
// //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
// //     return ExpertModel(
// //       id: doc.id,
// //       name: data['name'] ?? '이름 없음',
// //       reviews: data['reviews'] ?? 0,
// //     );
// //   }

// //   // fromJson 메서드를 사용하여 ExpertModel 객체로 변환
// //   factory ExpertModel.fromJson(Map<String, dynamic> json) {
// //     return ExpertModel(
// //       id: json['id'],
// //       name: json['name'],
// //       reviews: json['reviews'],
// //     );
// //   }

// //   // Firestore에 저장할 데이터 변환
// //   Map<String, dynamic> toFirestore() {
// //     return {
// //       'name': name,
// //       'reviews': reviews,
// //     };
// //   }
// // }

// // class ExpertProfileModel {
// //   final String id;
// //   final String name;
// //   final String description;
// //   final List<String> tags;
// //   final String profileImageUrl;

// //   ExpertProfileModel({
// //     required this.id,
// //     required this.name,
// //     required this.description,
// //     required this.tags,
// //     required this.profileImageUrl,
// //   });

// //   // Firestore 데이터를 ExpertProfileModel 객체로 변환
// //   factory ExpertProfileModel.fromFirestore(DocumentSnapshot doc) {
// //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
// //     return ExpertProfileModel(
// //       id: doc.id,
// //       name: data['name'] ?? '익명',
// //       description: data['description'] ?? '',
// //       tags: List<String>.from(data['tags'] ?? []),
// //       profileImageUrl: data['profileImageUrl'] ?? '',
// //     );
// //   }
// // }
