// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/api/matching/matching_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/api/matching/matching_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/matching.dart';

// /// **✅ 매칭 서비스 Provider**
// final matchingServiceProvider = Provider<MatchingService>((ref) {
//   final apiClient = ApiClient();
//   return MatchingService(
//       matchingRepository: MatchingRepository(apiClient: apiClient));
// });

// /// **✅ 매칭 컨트롤러 Provider**
// final matchingControllerProvider =
//     StateNotifierProvider<MatchingController, AsyncValue<List<MatchingModel>>>(
//         (ref) {
//   final service = ref.watch(matchingServiceProvider);
//   return MatchingController(service);
// });

// /// **📌 매칭 컨트롤러**
// class MatchingController
//     extends StateNotifier<AsyncValue<List<MatchingModel>>> {
//   final MatchingService matchingService;

//   MatchingController(this.matchingService) : super(const AsyncValue.loading()) {
//     fetchMatchings();
//   }

//   /// ✅ 모든 매칭 가져오기 (coffeechat + chewingchat)
//   Future<void> fetchMatchings({String? matchType, String? status}) async {
//     try {
//       final matches = await matchingService.getMatchings(matchType, status);
//       state = AsyncValue.data(matches);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// ✅ 매칭 생성 (멘토-멘티 or 멘티 간 매칭)
//   Future<void> createMatching({
//     required String menteeId,
//     String? mentorId, // 멘티 간 매칭(chewingchat)일 경우 mentorId 없음
//     required String matchType, // 'coffeechat' 또는 'chewingchat'
//   }) async {
//     try {
//       final success = await matchingService.createMatching(
//         menteeId: menteeId,
//         mentorId: mentorId,
//         matchType: matchType,
//       );

//       if (success) {
//         fetchMatchings(); // 매칭 후 다시 목록 갱신
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// ✅ 특정 멘티의 매칭 목록 가져오기
//   Future<void> fetchMatchingsByMentee(String menteeId,
//       {String? matchType}) async {
//     try {
//       final matches =
//           await matchingService.getMatchingsByMentee(menteeId, matchType);
//       state = AsyncValue.data(matches);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// ✅ 특정 멘토의 매칭 목록 가져오기
//   Future<void> fetchMatchingsByMentor(String mentorId) async {
//     try {
//       final matches = await matchingService.getMatchingsByMentor(mentorId);
//       state = AsyncValue.data(matches);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// ✅ 매칭 상태 업데이트 (승인/거절)
//   Future<void> updateMatchingStatus(String matchId, String status) async {
//     try {
//       final success =
//           await matchingService.updateMatchingStatus(matchId, status);
//       if (success) {
//         fetchMatchings();
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
// }
