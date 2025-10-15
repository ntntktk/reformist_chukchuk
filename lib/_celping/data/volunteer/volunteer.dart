import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
// import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class VolunteerService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  // final SharedPreferences _prefs;

  VolunteerService({
    required this.apiClient,
    // required SharedPreferences prefs,
  });
  //  : apiClient = apiClient;
  // _prefs = prefs;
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
  // Future<String?> _getAccessToken() async {
  //   try {
  //     return _prefs.getString('accessToken');
  //   } catch (e) {
  //     print("Error retrieving access token: $e");
  //     return null;
  //   }
  // }

  Future<Response?> getVolunteerCenter({
    required int page,
    required String sort,
    required String type,
    String? sido,
  }) async {
    try {
      String? token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/volunteer-centers',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': sort,
          'type': type,
          'sido': sido,
        },
        token: token,
      );
    } catch (e) {
      print("getVolunteerCenter error: $e");
      return null;
    }
  }

  Future<Response?> getVolunteerList({
    required int page,
    required String sort,
    required int celperIdx,
    required String requestTime,
  }) async {
    try {
      String? token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/celpers/$celperIdx/volunteers',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': sort,
          'requestTime': requestTime,
        },
        token: token,
      );
    } catch (e) {
      print("getVolunteerList error: $e");
      return null;
    }
  }

  Future<Response?> getVolunteerPDF({
    required int celperIdx,
    required String name,
    required String birthDay,
    required String volunteerId,
    required String volunteerCenterName,
    required String requestTime,
    required String email,
  }) async {
    try {
      String? token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/celpers/$celperIdx/pdf',
        queryParameters: {
          'name': name,
          'birthDay': birthDay,
          'volunteerId': volunteerId,
          'volunteerCenterName': volunteerCenterName,
          'requestTime': requestTime,
          'email': email,
        },
        token: token,
      );
    } catch (e) {
      print("getVolunteerPDF error: $e");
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

// // 자원봉사 센터 목록 조회
// Future<http.Response?> getVolunteerCenter(
//     int page, String sort, String type, String sido) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/volunteer-centers').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': sort,
//         'type': type,
//         'sido': sido,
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
//     print("getVolunteerCenter 에러: $e");
//     return null;
//   }
// }

// // 자원봉사 목록 조회
// Future<http.Response?> getVolunteerList(
//     int page, String sort, int celperIdx, String requestTime) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/volunteers')
//         .replace(queryParameters: {
//       'page': page.toString(),
//       'size': '10',
//       'sort': sort,
//       'requestTime': requestTime,
//     });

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
//     print("getVolunteerList 에러: $e");
//     return null;
//   }
// }

// // 자원봉사 PDF 다운로드
// Future<http.Response?> getVolunteerPDF({
//   required int celperIdx,
//   required String name,
//   required String birthDay,
//   required String volunteerId,
//   required String volunteerCenterName,
//   required String requestTime,
//   required String email,
// }) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/pdf').replace(
//       queryParameters: {
//         'name': name,
//         'birthDay': birthDay,
//         'volunteerId': volunteerId,
//         'volunteerCenterName': volunteerCenterName,
//         'requestTime': requestTime,
//         'email': email,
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
//     print("getVolunteerPDF 에러: $e");
//     return null;
//   }
// }
