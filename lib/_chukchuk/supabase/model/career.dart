// class MentorCareerModel {
//   final String id;
//   final String mentorId;
//   final String company;
//   final String jobTitle;
//   final DateTime startDate;
//   final DateTime? endDate;
//   final int experience;
//   final String verificationStatus;
//   final String? verificationProof;
//   final DateTime createdAt;

//   MentorCareerModel({
//     required this.id,
//     required this.mentorId,
//     required this.company,
//     required this.jobTitle,
//     required this.startDate,
//     this.endDate,
//     required this.experience,
//     required this.verificationStatus,
//     this.verificationProof,
//     required this.createdAt,
//   });

//   /// **📌 JSON 데이터에서 객체 생성 (Factory Constructor)**
//   factory MentorCareerModel.fromJson(Map<String, dynamic> json) {
//     return MentorCareerModel(
//       id: json['id'] as String,
//       mentorId: json['mentor_id'] as String,
//       company: json['company'] as String,
//       jobTitle: json['job_title'] as String,
//       startDate: DateTime.parse(json['start_date'] as String),
//       endDate: json['end_date'] != null
//           ? DateTime.parse(json['end_date'] as String)
//           : null,
//       experience: json['experience'] as int,
//       verificationStatus: json['verification_status'] as String,
//       verificationProof: json['verification_proof'] as String?,
//       createdAt: DateTime.parse(json['created_at'] as String),
//     );
//   }

//   /// **📌 객체를 JSON 형식으로 변환 (toJson)**
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'mentor_id': mentorId,
//       'company': company,
//       'job_title': jobTitle,
//       'start_date': startDate.toIso8601String(),
//       'end_date': endDate?.toIso8601String(),
//       'experience': experience,
//       'verification_status': verificationStatus,
//       'verification_proof': verificationProof,
//       'created_at': createdAt.toIso8601String(),
//     };
//   }
// }
