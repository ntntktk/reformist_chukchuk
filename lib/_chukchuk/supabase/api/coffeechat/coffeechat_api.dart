import 'package:lms_app/_chukchuk/model/coffee_chat_detail_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:logger/logger.dart';

class CoffeeChatApi {
  final ApiClient apiClient;

  CoffeeChatApi({required this.apiClient});

  /// **📌 커피챗 세션 생성**
  Future<CoffeeChatDetail> createChatSession(
      int duration, String startTime, String channelId) async {
    final response = await apiClient.post('/coffeechat/create', data: {
      'duration': duration,
      'startTime': startTime,
      'channelId': channelId,
    });
    Logger().i("✅ 커피챗 세션 생성: ${response.data}");
    if (response.data == null) {
      throw Exception('Failed to create chat session');
    }

    return CoffeeChatDetail.fromJson(response.data);
  }

  /// **📌 커피챗 세션 조회**
  Future<CoffeeChatDetail?> getChatSession(int chatSessionIdx) async {
    final response = await apiClient.get('/coffeechat/$chatSessionIdx');
    Logger().i("✅ 커피챗 세션 조회: ${response.data}");
    if (response.data == null) {
      return null;
    }
    return CoffeeChatDetail.fromJson(response.data);
  }

  /// **📌 참가자 추가**
  Future<void> addParticipant(
      String chatSessionId, String userId, String role) async {
    await apiClient.post('/coffeechat/$chatSessionId/participants', data: {
      'userId': userId,
      'role': role,
    });
  }

  /// **📌 참가자 목록 조회**
  Future<List<Map<String, dynamic>>> getParticipants(
      String chatSessionId) async {
    final response =
        await apiClient.get('/coffeechat/$chatSessionId/participants');
    return List<Map<String, dynamic>>.from(response.data);
  }

  /// **📌 질문 추가**
  Future<void> addQuestion(
      String chatSessionId, String userId, String questionText,
      {bool isPreQuestion = true}) async {
    await apiClient.post('/coffeechat/$chatSessionId/questions', data: {
      'userId': userId,
      'questionText': questionText,
      'isPreQuestion': isPreQuestion,
    });
  }

  /// **📌 질문 목록 조회**
  Future<List<Map<String, dynamic>>> getQuestions(String chatSessionId) async {
    final response =
        await apiClient.get('/coffeechat/$chatSessionId/questions');
    return List<Map<String, dynamic>>.from(response.data);
  }

  /// **📌 진행 중 & 지난 커피챗 세션 가져오기**
  Future<List<CoffeeChatDetail>> getUserChatSessions(int userIdx) async {
    final response = await apiClient.get('/coffeechat/sessions/$userIdx');
    Logger().i("✅ 사용자 커피챗 세션 개수: ${response.data.length}");

    return (response.data as List?)
            ?.map((e) => CoffeeChatDetail.fromJson(e))
            .toList() ??
        [];
  }

  /// **📌 멘토가 받은 커피챗 요청 조회**
  Future<List<CoffeeChatRequestForm>> getMentorChatRequests(
      int mentorIdx) async {
    // Future<List<CoffeeChatSession>> getMentorChatRequests(String mentorId) async {
    final response = await apiClient.get('/coffeechat/requests/$mentorIdx');

    return (response.data as List)
        .map((e) => CoffeeChatRequestForm.fromJson(e))
        .toList();
  }

  /// **📌 커피챗 요청 수락**
  Future<void> acceptCoffeeChatRequest(int chatSessionIdx) async {
    await apiClient.patch('/coffeechat/accept/$chatSessionIdx', data: {});
  }
}
