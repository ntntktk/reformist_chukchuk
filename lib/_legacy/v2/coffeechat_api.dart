// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/supabase/model/request.dart';
// // import 'package:lms_app/api/api_client.dart';
// // import 'package:lms_app/models/coffeechat_session.dart';

// class CoffeeChatApi {
//   final ApiClient apiClient;

//   CoffeeChatApi({required this.apiClient});

//   /// **📌 커피챗 세션 생성**
//   Future<CoffeeChatSession> createChatSession(
//       int duration, String startTime, String channelId) async {
//     final response = await apiClient.post('/coffeechat/create', data: {
//       'duration': duration,
//       'startTime': startTime,
//       'channelId': channelId,
//     });

//     return CoffeeChatSession.fromJson(response.data);
//   }

//   /// **📌 커피챗 세션 조회**
//   // Future<CoffeeChatSession> getChatSession(String chatSessionId) async {
//     final response = await apiClient.get('/coffeechat/$chatSessionId');
//     return CoffeeChatSession.fromJson(response.data);
//   }

//   /// **📌 참가자 추가**
//   Future<void> addParticipant(
//       String chatSessionId, String userId, String role) async {
//     await apiClient.post('/coffeechat/$chatSessionId/participants', data: {
//       'userId': userId,
//       'role': role,
//     });
//   }

//   /// **📌 참가자 목록 조회**
//   Future<List<Map<String, dynamic>>> getParticipants(
//       String chatSessionId) async {
//     final response =
//         await apiClient.get('/coffeechat/$chatSessionId/participants');
//     return List<Map<String, dynamic>>.from(response.data);
//   }

//   /// **📌 질문 추가**
//   Future<void> addQuestion(
//       String chatSessionId, String userId, String questionText,
//       {bool isPreQuestion = true}) async {
//     await apiClient.post('/coffeechat/$chatSessionId/questions', data: {
//       'userId': userId,
//       'questionText': questionText,
//       'isPreQuestion': isPreQuestion,
//     });
//   }

//   /// **📌 질문 목록 조회**
//   Future<List<Map<String, dynamic>>> getQuestions(String chatSessionId) async {
//     final response =
//         await apiClient.get('/coffeechat/$chatSessionId/questions');
//     return List<Map<String, dynamic>>.from(response.data);
//   }

//   /// **📌 진행 중 & 지난 커피챗 세션 가져오기**
//   Future<List<CoffeeChatSession>> getUserChatSessions(String userId) async {
//     final response = await apiClient.get('/coffeechat/sessions/$userId');

//     return (response.data as List)
//         .map((e) => CoffeeChatSession.fromJson(e))
//         .toList();
//   }

//   /// **📌 멘토가 받은 커피챗 요청 조회**
//   Future<List<RequestModel>> getMentorChatRequests(String mentorId) async {
//     // Future<List<CoffeeChatSession>> getMentorChatRequests(String mentorId) async {
//     final response = await apiClient.get('/coffeechat/requests/$mentorId');

//     return (response.data as List)
//         .map((e) => RequestModel.fromJson(e))
//         .toList();
//   }

//   /// **📌 커피챗 요청 수락**
//   Future<void> acceptCoffeeChatRequest(String chatSessionId) async {
//     await apiClient.patch('/coffeechat/accept/$chatSessionId', data: {});
//   }
//   // Future<List<CoffeeChatSession>> getUserChatSessions() async {
//   //   final response = await apiClient.get('/coffeechat/sessions');

//   //   return (response.data as List)
//   //       .map((e) => CoffeeChatSession.fromJson(e))
//   //       .toList();
//   // }

//   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
//   // Future<CoffeeChatHistory> getUserChatHistory() async {
//   //   final response = await apiClient.get('/coffeechat/history');

//   //   return CoffeeChatHistory.fromJson(response.data);
//   // }
// }
