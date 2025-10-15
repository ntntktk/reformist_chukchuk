// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_api.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_history.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/model/request.dart';
// import 'package:logger/logger.dart';
// // import 'package:lms_app/models/coffeechat_session.dart';
// // import 'package:lms_app/repositories/coffeechat_repository.dart';

// /// **📌 커피챗 서비스 프로바이더**
// final coffeeChatServiceProvider = Provider<CoffeeChatService>((ref) {
//   final coffeeChatRepository = CoffeeChatRepository(
//       coffeeChatApi: CoffeeChatApi(apiClient: ApiClient()));
//   return CoffeeChatService(coffeeChatRepository: coffeeChatRepository);
// });

// class CoffeeChatService {
//   final CoffeeChatRepository coffeeChatRepository;

//   CoffeeChatService({required this.coffeeChatRepository});

//   Future<CoffeeChatSession> createChatSession(
//       int duration, String startTime, String channelId) {
//     return coffeeChatRepository.createChatSession(
//         duration, startTime, channelId);
//   }

//   Future<CoffeeChatSession> getChatSession(String chatSessionId) {
//     return coffeeChatRepository.getChatSession(chatSessionId);
//   }

//   Future<void> addParticipant(
//       String chatSessionId, String userId, String role) {
//     return coffeeChatRepository.addParticipant(chatSessionId, userId, role);
//   }

//   Future<List<Map<String, dynamic>>> getParticipants(String chatSessionId) {
//     return coffeeChatRepository.getParticipants(chatSessionId);
//   }

//   Future<void> addQuestion(
//       String chatSessionId, String userId, String questionText,
//       {bool isPreQuestion = true}) {
//     return coffeeChatRepository.addQuestion(chatSessionId, userId, questionText,
//         isPreQuestion: isPreQuestion);
//   }

//   Future<List<Map<String, dynamic>>> getQuestions(String chatSessionId) {
//     return coffeeChatRepository.getQuestions(chatSessionId);
//   }

//   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
//   // Future<CoffeeChatHistory> getUserChatHistory() async {
//   //   return await coffeeChatRepository.getUserChatHistory();
//   // }

//   /// **✅ 진행 중 & 지난 커피챗 세션 가져오기**
//   Future<List<CoffeeChatSession>> getUserChatSessions(String userId) async {
//     try {
//       final response = await coffeeChatRepository.getUserChatSessions(userId);
//       final sessions = response;
//       // (response as List).map((e) => CoffeeChatSession.fromJson(e)).toList();

//       Logger().i("✅ 사용자 커피챗 세션 개수: ${sessions.length}");
//       return sessions;
//     } catch (e) {
//       Logger().e("❌ 커피챗 세션 가져오기 실패: $e");
//       throw Exception("커피챗 세션을 불러올 수 없습니다.");
//     }
//   }

//   /// **✅ 멘토가 받은 커피챗 요청 조회**
//   Future<List<RequestModel>> getMentorChatRequests(String mentorId) async {
//     try {
//       final response =
//           await coffeeChatRepository.getMentorChatRequests(mentorId);
//       Logger().i("✅ 멘토가 받은 커피챗 요청 개수: ${response.length}");
//       return response;
//     } catch (e) {
//       Logger().e("❌ 멘토 커피챗 요청 가져오기 실패: $e");
//       throw Exception("멘토 커피챗 요청을 불러올 수 없습니다.");
//     }
//   }

//   /// **✅ 커피챗 요청 수락**
//   Future<void> acceptCoffeeChatRequest(String chatSessionId) async {
//     try {
//       await coffeeChatRepository.acceptCoffeeChatRequest(chatSessionId);
//       Logger().i("✅ 커피챗 요청 수락 완료: $chatSessionId");
//     } catch (e) {
//       Logger().e("❌ 커피챗 요청 수락 실패: $e");
//       throw Exception("커피챗 요청을 수락할 수 없습니다.");
//     }
//   }
// }
