// career_verification_repository.dart
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:logger/logger.dart';

class CareerVerificationRepository {
  final ApiClient apiClient;

  CareerVerificationRepository({required this.apiClient});

  Future<Map<String, dynamic>> requestSimpleAuth({
    required String name,
    required String birthDate,
    required String phone,
    required int authType,
  }) async {
    Logger().i('requestSimpleAuth: $name, $birthDate, $phone, $authType');
    try {
      final response =
          await apiClient.post('/career-verification/request', data: {
        'name': name,
        'birthDate': birthDate,
        'phone': phone,
        'authType': authType,
      });

      Logger().i('requestSimpleAuth: $response');

      if (response.data['Status'] == 'OK') {
        // if (response.statusCode == 200) {
        Logger().i('✅ Tilko 인증 요청 성공: ${response.data}');
        return response.data['ResultData'];
      } else {
        throw Exception('인증 요청 실패: ${response.statusMessage}');
      }
    } catch (e) {
      Logger().e('❌ Tilko 인증 요청 실패: $e');
      rethrow;
    }
  }

  // career_verification_repository.dart
  Future<Map<String, dynamic>?> getSimpleAuthResult({
    required String token,
    required String txId,
    required String reqTxId,
  }) async {
    try {
      final response =
          await apiClient.post('/career-verification/result', data: {
        "token": token,
        "txId": txId,
        "reqTxId": reqTxId,
      });

      if (response.statusCode == 200) {
        Logger().i("✅ 인증 상태 조회 성공: ${response.data}");
        return response.data;
      } else {
        return null;
      }
    } catch (e) {
      Logger().e("❌ 인증 상태 조회 실패: $e");
      return null;
    }
  }

  /// **📌 경력증명서 요청**
  Future<Map<String, dynamic>?> requestQualificationRecord({
    required String token,
    required String txId,
    required String reqTxId,
    required String cxId,
    required String authType,
    required String name,
    required String birthDate,
    required String phone,
  }) async {
    final response = await apiClient
        .post('/career-verification/qualification-record', data: {
      'token': token,
      'txId': txId,
      'reqTxId': reqTxId,
      'cxId': cxId,
      'authType': authType,
      'name': name,
      'birthDate': birthDate,
      'phone': phone,
    });
    Logger().i("경력증명서 요청 응답: ${response.data}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      Logger().i("✅ 경력증명서 요청 성공: ${response.data}");
      return response.data;
    } else {
      Logger().e("❌ 경력증명서 요청 실패: ${response.statusMessage}");
      throw Exception('경력증명서 요청 실패: ${response.statusMessage}');
    }
  }
}
