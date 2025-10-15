import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:shared_preferences/shared_preferences.dart';
// import 'ApiClient.dart'; // ApiClient 클래스가 포함된 파일을 import
import 'package:dio/dio.dart';

final apiClient = ApiClient();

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

// Sub Activity Field 가져오기
Future<Response> getSubActivityField(String celperIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final response = await apiClient.get(
      '/api/celpers/$celperIdx/sub/activities',
    );

    return response;
  } catch (e) {
    print("getSubActivityField 에러: $e");
    rethrow;
  }
}

// Sub Activity Field 생성
Future<Response> postSubActivityField(Map<String, dynamic> data) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final response = await apiClient.post(
      '/api/activities/sub',
      data: data,
    );

    return response;
  } catch (e) {
    print("postSubActivityField 에러: $e");
    rethrow;
  }
}

// Sub Activity Field 수정
Future<Response> putSubActivityField(
    String celperIdx, Map<String, dynamic> data) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final response = await apiClient.put(
      '/api/celpers/$celperIdx/sub/activities',
      data: data,
    );

    return response;
  } catch (e) {
    print("putSubActivityField 에러: $e");
    rethrow;
  }
}

// Sub Activity Field 삭제
Future<Response> deleteSubActivityField(String subIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final response = await apiClient.delete(
      '/api/activities/sub/$subIdx',
    );

    return response;
  } catch (e) {
    print("deleteSubActivityField 에러: $e");
    rethrow;
  }
}

// // 서버 URL 설정
// const String serverUrl = "https://your-server-url.com";

// // 액세스 토큰 가져오기
// Future<String?> getAccessToken() async {
//   try {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getString('accessToken');
//   } catch (e) {
//     print("토큰을 가져오는 중 오류 발생: $e");
//     return null;
//   }
// }

// // Sub Activity Field 가져오기
// // - celperIdx에 해당하는 하위 활동 필드를 조회
// Future<http.Response> getSubActivityField(String celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/sub/activities');

//     final response = await http.get(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("getSubActivityField 에러: $e");
//     rethrow;
//   }
// }

// // Sub Activity Field 생성
// // - 새로운 하위 활동 필드 데이터를 생성
// Future<http.Response> postSubActivityField(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/activities/sub');

//     final response = await http.post(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//       body: jsonEncode(data),
//     );

//     return response;
//   } catch (e) {
//     print("postSubActivityField 에러: $e");
//     rethrow;
//   }
// }

// // Sub Activity Field 수정
// // - 특정 celperIdx에 해당하는 하위 활동 필드를 수정
// Future<http.Response> putSubActivityField(
//     String celperIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/sub/activities');

//     final response = await http.put(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//       body: jsonEncode(data),
//     );

//     return response;
//   } catch (e) {
//     print("putSubActivityField 에러: $e");
//     rethrow;
//   }
// }

// // Sub Activity Field 삭제
// // - 특정 subIdx에 해당하는 하위 활동 필드를 삭제
// Future<http.Response> deleteSubActivityField(String subIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/activities/sub/$subIdx');

//     final response = await http.delete(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("deleteSubActivityField 에러: $e");
//     rethrow;
//   }
// }
