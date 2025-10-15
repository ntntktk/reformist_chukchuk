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

// 실명 인증 생성
Future<http.Response?> postCertName(Map<String, dynamic> data) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/real-names/${data['idx']}');

    final response = await http.post(
      uri,
      headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
      body: jsonEncode({
        'name': data['name'],
        'registrationNumber': data['registrationNumber'],
      }),
    );

    return response;
  } catch (e) {
    print("postCertName 에러: $e");
    return null;
  }
}

// 실명 인증 조회
Future<http.Response?> certName(int celperIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/real-names').replace(
      queryParameters: {'celperIdx': celperIdx.toString()},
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
    print("certName 에러: $e");
    return null;
  }
}

// 은행 계좌 인증 생성
Future<http.Response?> postCertBank(Map<String, dynamic> data) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/accounts/${data['idx']}');

    final response = await http.post(
      uri,
      headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
      body: jsonEncode({
        'name': data['name'],
        'service': '2',
        'svcGbn': '2',
        'strGbn': '1',
        'strBankCode': data['bankCode'],
        'strAccountNo': data['accountNumber'],
      }),
    );

    return response;
  } catch (e) {
    print("postCertBank 에러: $e");
    return null;
  }
}

// 은행 계좌 인증 조회
Future<http.Response?> certBank(int celperIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/accounts').replace(
      queryParameters: {'celperIdx': celperIdx.toString()},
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
    print("certBank 에러: $e");
    return null;
  }
}

// 실명 인증 삭제
Future<http.Response?> deleteCertName(int celperIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/real-names/$celperIdx');

    final response = await http.delete(
      uri,
      headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    );

    return response;
  } catch (e) {
    print("deleteCertName 에러: $e");
    return null;
  }
}

// 은행 계좌 인증 삭제
Future<http.Response?> deleteCertBank(int celperIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/accounts/$celperIdx');

    final response = await http.delete(
      uri,
      headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    );

    return response;
  } catch (e) {
    print("deleteCertBank 에러: $e");
    return null;
  }
}
