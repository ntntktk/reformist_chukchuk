import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lms_app/_celping/data/_base/api.dart';

class BlockService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  BlockService({required this.apiClient});

  // Retrieve access token from secure storage
  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // Get Celper Blocks
  Future<Response?> getCelperBlock(int page, {required int celperIdx}) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/celpers/blocks',
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': celperIdx.toString(),
        },
        token: accessToken,
      );
    } catch (e) {
      print("getCelperBlocks error: $e");
      return null;
    }
  }

  // Get Celper Block for new Celping request
  Future<Response?> getCelperBlockForNewCelpingReq(
      {required int celperIdx, required int targetCelperIdx}) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/celpers/blocks',
        queryParameters: {
          'celperIdx': celperIdx.toString(),
          'targetCelperIdx': targetCelperIdx.toString(),
        },
        token: accessToken,
      );
    } catch (e) {
      print("getCelperBlockForNewCelpingReq error: $e");
      return null;
    }
  }

  // Create Celper Block
  Future<Response?> createCelperBlock(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/celpers/blocks',
        data: data,
        token: accessToken,
      );
    } catch (e) {
      print("createCelperBlock error: $e");
      return null;
    }
  }

  // Post Celper Block
  Future<Response?> postCelperBlock(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/celpers/blocks',
        data: data,
        token: accessToken,
      );
    } catch (e) {
      print("postCelperBlock error: $e");
      return null;
    }
  }

  // Delete Celper Block
  Future<Response?> deleteCelperBlock(int blockIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        '/api/celpers/blocks/$blockIdx',
        token: accessToken,
      );
    } catch (e) {
      print("deleteCelperBlock error: $e");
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

// // Celper Block 데이터 가져오기
// // - 페이지 번호(page)와 celperIdx에 따라 Celper Block 데이터를 조회
// Future<http.Response?> getCelperBlock(int page, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/blocks').replace(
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
//     print("getCelperBlock 에러: $e");
//     return null;
//   }
// }

// // 새로운 Celping 요청을 위한 Celper Block 데이터 가져오기
// Future<http.Response?> getCelperBlockForNewCelpingReq(
//     Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/blocks').replace(
//       queryParameters: {
//         'celperIdx': data['celperIdx'].toString(),
//         'targetCelperIdx': data['targetCelperIdx'].toString(),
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
//     print("getCelperBlockForNewCelpingReq 에러: $e");
//     return null;
//   }
// }

// // Celper Block 생성
// Future<http.Response?> postCelperBlock(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/blocks');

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
//     print("postCelperBlock 에러: $e");
//     return null;
//   }
// }

// // Celper Block 삭제
// Future<http.Response?> deleteCelperBlock(int blockIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/blocks/$blockIdx');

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
//     print("deleteCelperBlock 에러: $e");
//     return null;
//   }
// }
