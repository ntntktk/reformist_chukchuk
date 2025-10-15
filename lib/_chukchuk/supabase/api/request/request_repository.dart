import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:logger/logger.dart';

class RequestsRepository {
  final ApiClient apiClient;

  RequestsRepository({required this.apiClient});

  /// ✅ 요청서 생성
  Future<bool> createRequest({
    required int userIdx,
    required int mentorIdx,
    required String category,
    required String details,
  }) async {
    try {
      final response = await apiClient.post('/requests', data: {
        'userId': userIdx,
        'mentorId': mentorIdx, // ✅ 멘토 ID 추가
        'category': category,
        'details': details,
        'status': 'pending', // ✅ 기본값 설정
      });

      Logger().i("✅ 요청서 생성 성공: ${response.data}");
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      Logger().e("❌ 요청서 생성 실패: $e");
      return false;
    }
  }

  /// ✅ 요청 목록 가져오기 (필터링 가능)
  Future<List<CoffeeChatRequestForm>> getRequests({String? status}) async {
    try {
      final response = await apiClient.get('/requests', queryParams: {
        'status': status, // ✅ 상태별 필터링 지원
      });

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((req) => CoffeeChatRequestForm.fromJson(req)).toList();
      } else {
        throw Exception("요청 목록 가져오기 실패");
      }
    } catch (e) {
      Logger().e("❌ 요청 목록 가져오기 실패: $e");
      return [];
    }
  }

  /// ✅ 특정 멘토의 요청서 가져오기
  Future<List<CoffeeChatRequestForm>> getRequestsByMentor(String mentorId,
      {String? status}) async {
    try {
      final response =
          await apiClient.get('/requests/mentor/$mentorId', queryParams: {
        'status': status,
      });

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((req) => CoffeeChatRequestForm.fromJson(req)).toList();
      } else {
        throw Exception("멘토 요청 목록 가져오기 실패");
      }
    } catch (e) {
      Logger().e("❌ 멘토 요청 목록 가져오기 실패: $e");
      return [];
    }
  }

  /// ✅ 요청 상태 업데이트 (승인/거절)
  Future<bool> updateRequestStatus(String requestId, String status) async {
    try {
      final response =
          await apiClient.patch('/requests/$requestId/status', data: {
        'status': status,
      });

      return response.statusCode == 200;
    } catch (e) {
      Logger().e("❌ 요청 상태 업데이트 실패: $e");
      return false;
    }
  }
}
