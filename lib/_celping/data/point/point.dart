import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';
// import 'api_client.dart';

class PointService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  PointService({required this.apiClient});

  // 액세스 토큰 가져오기
  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      Logger().e("Error retrieving access token: $e");
      return null;
    }
  }

  // 포인트 수정
  Future<Response?> putPoint(int celperIdx, Map<String, dynamic> data) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.put(
        '/api/points/$celperIdx',
        data: data,
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("putPoint error: $e");
      return null;
    }
  }

  // 특정 Celper의 포인트 내역 조회
  Future<Response?> getPointHistoryByIdx(int page, int celperIdx) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/points/history',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': celperIdx.toString(),
        },
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("getPointHistoryByIdx error: $e");
      return null;
    }
  }

  // 특정 Celper의 월별 포인트 내역 조회
  Future<Response?> getPointHistoryByIdxAndMonth(
      int page, int celperIdx, String date) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/points/history',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': celperIdx.toString(),
          'startTime': date,
        },
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("getPointHistoryByIdxAndMonth error: $e");
      return null;
    }
  }

  // 특정 Celper의 월별 및 유형별 포인트 내역 조회
  Future<Response?> getPointHistoryByIdxAndMonthAndType(
      int page, int celperIdx, String date, List<String> types) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/points/history',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': celperIdx.toString(),
          'startTime': date,
          'types': types.join(','),
        },
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("getPointHistoryByIdxAndMonthAndType error: $e");
      return null;
    }
  }

  // 출금 내역 조회
  Future<Response?> getWithDrawl() async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/points/history/withdrawls',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("getWithDrawl error: $e");
      return null;
    }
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

// // 포인트 수정
// Future<http.Response?> putPoint(
//     int celperIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/points/$celperIdx');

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
//     print("putPoint 에러: $e");
//     return null;
//   }
// }

// // 특정 Celper의 포인트 내역 조회
// Future<http.Response?> getPointHistoryByIdx(int page, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/points/history').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'celperIdx': celperIdx.toString(),
//       },
//     );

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
//     print("getPointHistoryByIdx 에러: $e");
//     return null;
//   }
// }

// // 특정 Celper의 월별 포인트 내역 조회
// Future<http.Response?> getPointHistoryByIdxAndMonth(
//     int page, int celperIdx, String date) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/points/history').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'celperIdx': celperIdx.toString(),
//         'startTime': date,
//       },
//     );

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
//     print("getPointHistoryByIdxAndMonth 에러: $e");
//     return null;
//   }
// }

// // 특정 Celper의 월별 및 유형별 포인트 내역 조회
// Future<http.Response?> getPointHistoryByIdxAndMonthAndType(
//     int page, int celperIdx, String date, List<String> types) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/points/history').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'celperIdx': celperIdx.toString(),
//         'startTime': date,
//         'types': types.join(','),
//       },
//     );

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
//     print("getPointHistoryByIdxAndMonthAndType 에러: $e");
//     return null;
//   }
// }

// // 출금 내역 조회
// Future<http.Response?> getWithDrawl() async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/points/history/withdrawls');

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
//     print("getWithDrawl 에러: $e");
//     return null;
//   }
// }
