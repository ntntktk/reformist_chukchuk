// import 'package:dio/dio.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/model/matching.dart';
// import 'package:logger/logger.dart';

// class MatchingRepository {
//   final ApiClient apiClient;

//   MatchingRepository({required this.apiClient});

//   /// ✅ 매칭 생성
//   Future<bool> createMatching({
//     required String menteeId,
//     String? mentorId,
//     required String matchType,
//   }) async {
//     try {
//       final response = await apiClient.post('/matchings', data: {
//         'menteeId': menteeId,
//         'mentorId': mentorId,
//         'matchType': matchType,
//         'status': 'pending',
//       });

//       Logger().i("✅ 매칭 생성 성공: ${response.data}");
//       return response.statusCode == 200 || response.statusCode == 201;
//     } catch (e) {
//       Logger().e("❌ 매칭 생성 실패: $e");
//       return false;
//     }
//   }

//   /// ✅ 모든 매칭 가져오기
//   Future<List<MatchingModel>> getMatchings(
//       String? matchType, String? status) async {
//     try {
//       final response = await apiClient.get('/matchings', queryParams: {
//         'matchType': matchType,
//         'status': status,
//       });

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         return data.map((match) => MatchingModel.fromJson(match)).toList();
//       } else {
//         throw Exception("매칭 목록 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 매칭 목록 가져오기 실패: $e");
//       return [];
//     }
//   }

//   /// ✅ 특정 멘티의 매칭 가져오기
//   Future<List<MatchingModel>> getMatchingsByMentee(
//       String menteeId, String? matchType) async {
//     try {
//       final response =
//           await apiClient.get('/matchings/mentee/$menteeId', queryParams: {
//         'matchType': matchType,
//       });

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         return data.map((match) => MatchingModel.fromJson(match)).toList();
//       } else {
//         throw Exception("멘티 매칭 목록 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 멘티 매칭 목록 가져오기 실패: $e");
//       return [];
//     }
//   }

//   /// ✅ 특정 멘토의 매칭 가져오기
//   Future<List<MatchingModel>> getMatchingsByMentor(String mentorId) async {
//     try {
//       final response = await apiClient.get('/matchings/mentor/$mentorId');

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         return data.map((match) => MatchingModel.fromJson(match)).toList();
//       } else {
//         throw Exception("멘토 매칭 목록 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 멘토 매칭 목록 가져오기 실패: $e");
//       return [];
//     }
//   }

//   /// ✅ **매칭 상태 업데이트 (승인/거절)**
//   Future<bool> updateMatchingStatus(String matchId, String status) async {
//     try {
//       final response = await apiClient.patch(
//         '/coffeechat_matches/$matchId/status',
//         data: {'status': status},
//       );

//       if (response.statusCode == 200) {
//         Logger().i("✅ 매칭 상태 업데이트 성공: matchId=$matchId, status=$status");
//         return true;
//       } else {
//         throw Exception("매칭 상태 업데이트 실패: ${response.statusCode}");
//       }
//     } catch (e) {
//       Logger().e("❌ 매칭 상태 업데이트 실패: $e");
//       return false;
//     }
//   }
// }
