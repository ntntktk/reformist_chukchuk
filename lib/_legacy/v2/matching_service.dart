// import 'package:lms_app/_chukchuk/supabase/api/matching/matching_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/model/matching.dart';

// class MatchingService {
//   final MatchingRepository matchingRepository;

//   MatchingService({required this.matchingRepository});

//   /// ✅ 매칭 생성
//   Future<bool> createMatching({
//     required String menteeId,
//     String? mentorId,
//     required String matchType,
//   }) async {
//     return await matchingRepository.createMatching(
//       menteeId: menteeId,
//       mentorId: mentorId,
//       matchType: matchType,
//     );
//   }

//   /// ✅ 모든 매칭 가져오기
//   Future<List<MatchingModel>> getMatchings(
//       String? matchType, String? status) async {
//     return await matchingRepository.getMatchings(matchType, status);
//   }

//   /// ✅ 특정 멘티의 매칭 가져오기
//   Future<List<MatchingModel>> getMatchingsByMentee(
//       String menteeId, String? matchType) async {
//     return await matchingRepository.getMatchingsByMentee(menteeId, matchType);
//   }

//   /// ✅ 특정 멘토의 매칭 가져오기
//   Future<List<MatchingModel>> getMatchingsByMentor(String mentorId) async {
//     return await matchingRepository.getMatchingsByMentor(mentorId);
//   }

//   /// ✅ 매칭 상태 업데이트
//   Future<bool> updateMatchingStatus(String matchId, String status) async {
//     return await matchingRepository.updateMatchingStatus(matchId, status);
//   }
// }
