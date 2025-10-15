import 'package:http/http.dart' as http;

import 'package:dio/dio.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TermsService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  TermsService({required this.apiClient});
// 액세스 토큰 가져오기
  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // 이용 약관 조회
  Future<List<dynamic>?> getTerms() async {
    try {
      final response = await apiClient.get('/api/terms');
      if (response.statusCode == 200) {
        return response.data['content'];
      }
    } catch (e) {
      print("getTerms 에러: $e");
    }
    return null;
  }
}

// // 서버 URL 설정
// const String serverUrl = "https://your-server-url.com";

// // 이용 약관 조회
// Future<http.Response?> getTerms() async {
//   try {
//     final uri = Uri.parse('$serverUrl/api/terms');

//     final response = await http.get(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("getTerms 에러: $e");
//     return null;
//   }
// }
