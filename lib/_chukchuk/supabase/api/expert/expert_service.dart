// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert/expert_repository.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert_repository.dart';

// class ExpertService {
//   final ExpertRepository expertRepository;

//   ExpertService({required this.expertRepository});

//   /// **📌 전문가 등록 요청**
//   Future<bool> registerExpert({
//     required String userId,
//     required String company,
//     required String jobTitle,
//     required int experience,
//     String? education,
//     List<String>? awards,
//     List<String>? activities,
//     List<String>? benefits,
//   }) async {
//     return await expertRepository.registerExpert(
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

//   /// **📌 전문가 목록 가져오기**
//   Future<List<ExpertModel>> getExperts() async {
//     return await expertRepository.getExperts();
//   }

//   getExpertProfile(String expertId) async {
//     return await expertRepository.getExpertProfile(expertId);
//   }
// }
