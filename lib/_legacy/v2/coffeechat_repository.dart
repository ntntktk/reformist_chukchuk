// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_api.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_history.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/supabase/model/request.dart';
// // import 'package:lms_app/api/coffeechat_api.dart';
// // import 'package:lms_app/models/coffeechat_session.dart';

// class CoffeeChatRepository {
//   final CoffeeChatApi coffeeChatApi;

//   CoffeeChatRepository({required this.coffeeChatApi});

//   Future<CoffeeChatSession> createChatSession(
//       int duration, String startTime, String channelId) {
//     return coffeeChatApi.createChatSession(duration, startTime, channelId);
//   }

//   Future<CoffeeChatSession> getChatSession(String chatSessionId) {
//     return coffeeChatApi.getChatSession(chatSessionId);
//   }

//   Future<void> addParticipant(
//       String chatSessionId, String userId, String role) {
//     return coffeeChatApi.addParticipant(chatSessionId, userId, role);
//   }

//   Future<List<Map<String, dynamic>>> getParticipants(String chatSessionId) {
//     return coffeeChatApi.getParticipants(chatSessionId);
//   }

//   Future<void> addQuestion(
//       String chatSessionId, String userId, String questionText,
//       {bool isPreQuestion = true}) {
//     return coffeeChatApi.addQuestion(chatSessionId, userId, questionText,
//         isPreQuestion: isPreQuestion);
//   }

//   Future<List<Map<String, dynamic>>> getQuestions(String chatSessionId) {
//     return coffeeChatApi.getQuestions(chatSessionId);
//   }

//   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
//   // Future<CoffeeChatHistory> getUserChatHistory() async {
//   //   final response = await coffeeChatApi.getUserChatHistory();

//   //   return response;
//   //   // CoffeeChatHistory.fromJson(response.data);
//   // }

//   /// **✅ 진행 중 & 지난 커피챗 세션 가져오기**
//   Future<List<CoffeeChatSession>> getUserChatSessions(String userId) async {
//     final response = await coffeeChatApi.getUserChatSessions(userId);

//     return response;
//     // (response as List)
//     //     .map((e) => CoffeeChatSession.fromJson(e))
//     //     .toList();
//   }

//   /// **✅ 멘토가 받은 커피챗 요청 조회**
//   Future<List<RequestModel>> getMentorChatRequests(String mentorId) async {
//     return await coffeeChatApi.getMentorChatRequests(mentorId);
//   }

//   /// **✅ 커피챗 요청 수락**
//   Future<void> acceptCoffeeChatRequest(String chatSessionId) async {
//     return await coffeeChatApi.acceptCoffeeChatRequest(chatSessionId);
//   }
// }
