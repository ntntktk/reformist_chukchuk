// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:logger/logger.dart';

// class MentorModel {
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
//   final int? popularity;

//   final bool? isBookmarked; // 인기도 추가 가능

//   MentorModel({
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
//     this.popularity,
//     this.isBookmarked = false,
//   });

//   /// ✅ **Supabase의 JSON 데이터를 `ExpertModel`로 변환**
//   factory MentorModel.fromJson(Map<String, dynamic> json) {
//     Logger().i('MentorModel.fromJson: $json');
//     return MentorModel(
//       id: json['id'] ?? '',
//       userId: json['userId'] ?? '',
//       // json['user_id'] ?? '',
//       name:
//           //  json['users']['full_name'] ?? '알 수 없음',
//           json['name'] ?? '알 수 없음',
//       company: json['company'] ?? '',
//       jobTitle: json['jobTitle'] ?? '',
//       // json['job_title'] ?? '',
//       experience: json['experience'] ?? 0,
//       education: json['education'],
//       awards: json['awards'] != null ? List<String>.from(json['awards']) : [],
//       activities: json['activities'] != null
//           ? List<String>.from(json['activities'])
//           : [],
//       benefits:
//           json['benefits'] != null ? List<String>.from(json['benefits']) : [],
//       profileImage:
//           //  json['users']['avatar_url'],
//           json['profileImage'],
//       // json['profile_image'],
//       rating: (json['rating'] ?? 0).toDouble(),
//       popularity: json['popularity'],
//       isBookmarked: json['isBookmarked'] ?? false,
//     );
//   }

//   /// ✅ **객체를 JSON으로 변환 (Supabase 업로드 용)**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'user_id': userId,
//       'name': name,
//       'company': company,
//       'jobTitle': jobTitle,
//       // 'job_title': jobTitle,
//       'experience': experience,
//       'education': education,
//       'awards': awards,
//       'activities': activities,
//       'benefits': benefits,
//       'profile_image': profileImage,
//       'rating': rating,
//       'popularity': popularity,
//       'isBookmarked': isBookmarked ?? false,
//     };
//   }
// }
