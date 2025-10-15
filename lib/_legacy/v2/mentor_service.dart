// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/model/career.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert_repository.dart';

// class MentorService {
//   final MentorRepository mentorRepository;

//   MentorService({required this.mentorRepository});

//   /// **📌 전문가 등록 요청**
//   Future<bool> registerMentor({
//     required String userId,
//     required String company,
//     required String jobTitle,
//     required int experience,
//     String? education,
//     List<String>? awards,
//     List<String>? activities,
//     List<String>? benefits,
//   }) async {
//     return await mentorRepository.registerMentor(
//       userId: userId,
//       company: company,
//       jobTitle: jobTitle,
//       experience: experience,
//       education: education,
//       awards: awards,
//       activities: activities,
//       benefits: benefits,
//     );
//   }

//   /// **✅ 멘토 커리어 등록 (Repository 호출)**
//   Future<bool> registerMentorCareer({
//     required String userId,
//     required List<Map<String, dynamic>> careers,
//   }) async {
//     return await mentorRepository.addMentorCareer(
//         userId: userId, careers: careers);
//   }

//   /// **📌 전문가 목록 가져오기**
//   Future<List<MentorModel>> getMentors() async {
//     return await mentorRepository.getMentors();
//   }

//   Future<MentorModel?> getMentorProfile(String mentorId) async {
//     return await mentorRepository.getMentorProfile(mentorId);
//   }

//   /// ✅ **멘토 프로필 업데이트**
//   Future<bool> updateMentorProfile({
//     required String userId,
//     required Map<String, dynamic> updates,
//   }) async {
//     return await mentorRepository.updateMentorProfile(
//         userId: userId, updates: updates);
//   }

//   /// ✅ **닉네임 변경**
//   Future<bool> updateUserNickname({
//     required String userId,
//     required String newNickname,
//   }) async {
//     return await mentorRepository.updateUserNickname(
//         userId: userId, newNickname: newNickname);
//   }

//   /// ✅ **프로필 이미지 변경**
//   Future<bool> updateUserProfileImage({
//     required String userId,
//     required String imageUrl,
//   }) async {
//     return await mentorRepository.updateUserProfileImage(
//         userId: userId, imageUrl: imageUrl);
//   }

//   /// ✅ **멘토 경력 추가**
//   Future<bool> addMentorCareer({
//     required String userId,
//     required List<Map<String, dynamic>> careers,
//   }) async {
//     return await mentorRepository.addMentorCareer(
//         userId: userId, careers: careers);
//   }

//   /// ✅ 멘토 리뷰 가져오기
//   Future<List<ReviewModel>> getMentorReviews(String mentorId) async {
//     return await mentorRepository.getMentorReviews(mentorId);
//   }

//   /// ✅ **멘토의 모든 커리어 가져오기**
//   Future<List<MentorCareerModel>> getMentorCareers(String mentorId) async {
//     return await mentorRepository.getMentorCareers(mentorId);
//   }

//   Future<List<MentorModel>> getMentorsByUserId(String userId) async {
//     return await mentorRepository.getMentorsByUserId(userId);
//   }
// }
