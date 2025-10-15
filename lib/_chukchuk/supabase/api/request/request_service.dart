import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/request/request_repository.dart';

class RequestsService {
  final RequestsRepository requestsRepository;

  RequestsService({required this.requestsRepository});

  /// ✅ 요청서 생성
  Future<bool> createRequest({
    required int userIdx,
    required int mentorIdx,
    required String category,
    required String details,
  }) async {
    return await requestsRepository.createRequest(
      userIdx: userIdx,
      mentorIdx: mentorIdx,
      category: category,
      details: details,
    );
  }

  /// ✅ 모든 요청서 가져오기 (필터링 포함)
  Future<List<CoffeeChatRequestForm>> getRequests({String? status}) async {
    return await requestsRepository.getRequests(status: status);
  }

  /// ✅ 특정 멘토의 요청서 가져오기
  Future<List<CoffeeChatRequestForm>> getRequestsByMentor(String mentorId,
      {String? status}) async {
    return await requestsRepository.getRequestsByMentor(mentorId,
        status: status);
  }

  /// ✅ 요청 상태 업데이트
  Future<bool> updateRequestStatus(String requestId, String status) async {
    return await requestsRepository.updateRequestStatus(requestId, status);
  }
}
