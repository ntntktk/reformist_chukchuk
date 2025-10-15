import 'package:lms_app/_chukchuk/model/coffee_chat_detail_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_api.dart';
import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';

class CoffeeChatRepository {
  final CoffeeChatApi coffeeChatApi;

  CoffeeChatRepository({required this.coffeeChatApi});

  Future<CoffeeChatDetail> createChatSession(
      int duration, String startTime, String channelId) {
    return coffeeChatApi.createChatSession(duration, startTime, channelId);
  }

  Future<CoffeeChatDetail?> getChatSession(int chatSessionIdx) {
    return coffeeChatApi.getChatSession(chatSessionIdx);
  }

  Future<void> addParticipant(
      String chatSessionId, String userId, String role) {
    return coffeeChatApi.addParticipant(chatSessionId, userId, role);
  }

  Future<List<Map<String, dynamic>>> getParticipants(String chatSessionId) {
    return coffeeChatApi.getParticipants(chatSessionId);
  }

  Future<void> addQuestion(
      String chatSessionId, String userId, String questionText,
      {bool isPreQuestion = true}) {
    return coffeeChatApi.addQuestion(chatSessionId, userId, questionText,
        isPreQuestion: isPreQuestion);
  }

  Future<List<Map<String, dynamic>>> getQuestions(String chatSessionId) {
    return coffeeChatApi.getQuestions(chatSessionId);
  }

  /// **✅ 진행 중 & 지난 커피챗 세션 가져오기**
  Future<List<CoffeeChatDetail>> getUserChatSessions(int userIdx) async {
    final response = await coffeeChatApi.getUserChatSessions(userIdx);
    return response;
  }

  /// **✅ 멘토가 받은 커피챗 요청 조회**
  Future<List<CoffeeChatRequestForm>> getMentorChatRequests(
      int mentorIdx) async {
    return await coffeeChatApi.getMentorChatRequests(mentorIdx);
  }

  /// **✅ 커피챗 요청 수락**
  Future<void> acceptCoffeeChatRequest(int chatSessionIdx) async {
    return await coffeeChatApi.acceptCoffeeChatRequest(chatSessionIdx);
  }
}
