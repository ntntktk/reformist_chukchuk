// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_match.dart';

// class ReservationRepository {
//   final ApiClient apiClient;

//   ReservationRepository({required this.apiClient});

//   /// **✅ 멘티가 매칭 요청**
//   Future<String> requestMatch(
//       String menteeId, String mentorId, String requestedTime) async {
//     final response = await apiClient
//         .post('/coffeechat-reservation/$menteeId/request/$mentorId', data: {
//       'requestedTime': requestedTime,
//     });

//     return response.data['matchId'];
//   }

//   /// **✅ 매칭 승인**
//   Future<void> acceptMatch(String matchId) async {
//     await apiClient.post('/coffeechat-reservation/$matchId/accept');
//   }

//   /// **✅ 매칭 거절**
//   Future<void> rejectMatch(String matchId) async {
//     await apiClient.post('/coffeechat-reservation/$matchId/reject');
//   }

//   /// **✅ 예약 가능한 슬롯 가져오기**
//   Future<List<CoffeeChatMatch>> getAvailableSlots(String mentorId) async {
//     final response =
//         await apiClient.get('/coffeechat-reservation/$mentorId/slots');

//     return (response.data as List)
//         .map((e) => CoffeeChatMatch.fromJson(e))
//         .toList();
//   }

//   /// **✅ 대기 중인 매칭 리스트 가져오기**
//   Future<List<CoffeeChatMatch>> getPendingMatches() async {
//     final response =
//         await apiClient.get('/coffeechat-reservation/pending-matches');

//     return (response.data as List)
//         .map((e) => CoffeeChatMatch.fromJson(e))
//         .toList();
//   }
// }
