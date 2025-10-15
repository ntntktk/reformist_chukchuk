// import 'package:dio/dio.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:logger/logger.dart';

// class ExpertRepository {
//   final ApiClient apiClient;

//   ExpertRepository({required this.apiClient});

//   /// **📌 전문가 등록 API 호출**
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
//     try {
//       final response = await apiClient.post('/experts/register', data: {
//         'user_id': userId,
//         'company': company,
//         'job_title': jobTitle,
//         'experience': experience,
//         'education': education,
//         'awards': awards,
//         'activities': activities,
//         'benefits': benefits,
//       });

//       Logger().i("🚀 전문가 등록 요청: ${response.data}");

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Logger().i("✅ 전문가 등록 성공: ${response.data}");
//         return true;
//       }
//       return false;
//     } catch (e) {
//       Logger().e("❌ 전문가 등록 실패: $e");
//       return false;
//     }
//   }

//   /// **📌 전문가 목록 가져오기**
//   Future<List<ExpertModel>> getExperts() async {
//     try {
//       final response = await apiClient.get('/experts');

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         return data.map((expert) => ExpertModel.fromJson(expert)).toList();
//       } else {
//         throw Exception("전문가 목록 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 전문가 목록 가져오기 실패: $e");
//       return [];
//     }
//   }

//   Future<ExpertModel?> getExpertProfile(String expertId) async {
//     try {
//       final response = await apiClient.get('/experts/$expertId');

//       if (response.statusCode == 200) {
//         return ExpertModel.fromJson(response.data);
//       } else {
//         throw Exception("전문가 정보 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 전문가 정보 가져오기 실패: $e");
//       return null;
//     }
//   }
// }
