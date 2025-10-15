import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// 서버 URL 설정
const String serverUrl = "https://your-server-url.com";

// 액세스 토큰 가져오기
Future<String?> getAccessToken() async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
  } catch (e) {
    print("토큰을 가져오는 중 오류 발생: $e");
    return null;
  }
}

// 빌링 데이터 가져오기
// - 특정 크기(size)에 따라 빌링 정책 데이터를 조회
Future<http.Response?> getBilling(int size) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/billing-policy').replace(
      queryParameters: {
        'page': '0',
        'size': size.toString(),
      },
    );

    final response = await http.get(
      uri,
      headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    );

    return response;
  } catch (e) {
    print("getBilling 에러: $e");
    return null;
  }
}
