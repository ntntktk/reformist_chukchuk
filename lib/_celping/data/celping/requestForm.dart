import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';

class RequestFormService {
  final ApiClient apiClient;
  // final Dio dio;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  RequestFormService({
    required this.apiClient,
    // required this.dio,
  });

  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      Logger().i('AccessToken retrieved: $token');
      return token;
    } catch (e) {
      Logger().e("Error reading token from secure storage: $e");
      return null;
    }
  }

  Future<Response?> getRequestForm({
    required int size,
    required int page,
    required String sort,
    required Map<String, dynamic> data,
  }) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        // dio.get(
        '/api/request-forms',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // }),
        queryParameters: {
          'size': size,
          'page': page,
          'sort': 'requestForm.$sort',
          'celperIdx': data['celperIdx'],
          'locationSi': data['locationSi'],
          'locationDong': data['locationDong'],
          'largeActivityField': data['largeActivityField'],
          'isComplete': data['isComplete'],
        },
      );
    } catch (e) {
      Logger().e("getRequestForm error: $e");
      return null;
    }
  }

  Future<Response?> getRequestFormByIdx(int requestFormIdx) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        // dio.get(
        '/api/request-forms/$requestFormIdx',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // options: Options(
        //   headers: {
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //     'Authorization': 'Bearer $token',
        //   },
        // ),
      );
    } catch (e) {
      Logger().e("getRequestFormByIdx error: $e");
      return null;
    }
  }

  Future<Response?> getRequestFormCelping({
    required int size,
    required int page,
    required String sort,
    required Map<String, dynamic> data,
  }) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        // dio.get(
        '/api/request-forms/celpings',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // }),
        queryParameters: {
          'size': size,
          'page': page,
          'sort': 'requestForm.$sort',
          'searchType': data['searchType'],
          'locationSi': data['locationSi'],
          'locationDong': data['locationDong'],
          'largeActivityField': data['largeActivityField'],
          'middleActivityField': data['middleActivityField'],
          'isComplete': data['isComplete'],
          'keyword': data['keyword'],
        },
      );
    } catch (e) {
      Logger().e("getRequestFormCelping error: $e");
      return null;
    }
  }

  // 지원 정보 조회
  Future<Response?> getRequestFormSupport({
    required int size,
    required int page,
    required String sort,
    required Map<String, dynamic> data,
  }) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient
          .get('/api/request-forms/supports', queryParameters: {
        'size': size,
        'page': page,
        'sort': 'requestForm.$sort',
        'requestFormIdx': data['requestFormIdx'],
        'supportCelperIdx': data['supportCelperIdx'],
        'isComplete': data['isComplete'],
        'state': data['state'],
      }, headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
    } catch (e) {
      Logger().e("getRequestFormSupport error: $e");
      return null;
    }
  }

  Future<Response?> postRequestForm(Map<String, dynamic> data) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.post(
        // dio.post(
        '/api/request-forms',
        data: data,
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // }),
      );
    } catch (e) {
      Logger().e("postRequestForm error: $e");
      return null;
    }
  }

  Future<Response?> putRequestForm(int idx, Map<String, dynamic> data) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.put(
        // dio.put(
        '/api/request-forms/$idx',
        data: data,
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // }),
      );
    } catch (e) {
      Logger().e("putRequestForm error: $e");
      return null;
    }
  }

  Future<Response?> deleteRequestForm(int idx) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        // dio.delete(
        '/api/request-forms/$idx',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // }),
      );
    } catch (e) {
      Logger().e("deleteRequestForm error: $e");
      return null;
    }
  }

  Future<Response?> postRequestFormAll(FormData requestFormDto) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.post(
        // dio.post(
        '/api/request-forms/all',
        data: requestFormDto,
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'multipart/form-data',
          'Authorization': 'Bearer $token',
        },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'multipart/form-data',
        //   'Authorization': 'Bearer $token',
        // }),
      );
    } catch (e) {
      Logger().e("postRequestFormAll error: $e");
      return null;
    }
  }

  Future<Response?> postRecentRequestForm() async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.post(
        // dio.post(
        '/api/request-forms/recent',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // }),
      );
    } catch (e) {
      Logger().e("postRecentRequestForm error: $e");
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

// // Request Form 데이터 가져오기
// Future<http.Response?> getRequestForm(
//     int size, int page, String sort, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/request-forms').replace(
//       queryParameters: {
//         'size': size.toString(),
//         'page': page.toString(),
//         'sort': 'requestForm.$sort',
//         'celperIdx': data['celperIdx'].toString(),
//         'locationSi': data['locationSi'],
//         'locationDong': data['locationDong'],
//         'largeActivityField': data['largeActivityField'],
//         'isComplete': data['isComplete'].toString(),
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
//     print("getRequestForm 에러: $e");
//     return null;
//   }
// }

// // Request Form 생성
// Future<http.Response?> postRequestForm(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/request-forms');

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
//     print("postRequestForm 에러: $e");
//     return null;
//   }
// }

// // Request Form 수정
// Future<http.Response?> putRequestForm(
//     int idx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/request-forms/$idx');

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
//     print("putRequestForm 에러: $e");
//     return null;
//   }
// }

// // Request Form 삭제
// Future<http.Response?> deleteRequestForm(int idx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/request-forms/$idx');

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
//     print("deleteRequestForm 에러: $e");
//     return null;
//   }
// }
