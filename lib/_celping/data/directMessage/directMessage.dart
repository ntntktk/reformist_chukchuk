import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';
import 'package:dio/dio.dart';

class DMService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  DMService({required this.apiClient});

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

  Future<Response?> postDirectMessageRooms(Map<String, dynamic> data) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/direct-message-rooms',
        data: data,
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("postDirectMessageRooms error: $e");
      return null;
    }
  }

  Future<Response?> putDirectMessageRooms(Map<String, dynamic> data) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.put(
        '/api/direct-message-rooms/${data['roomIdx']}',
        data: {
          'channelName': data['channelName'],
          'agoraToken': data['agoraToken'],
        },
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("putDirectMessageRooms error: $e");
      return null;
    }
  }

  Future<Response?> getDirectMessageRooms(Map<String, dynamic> data) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/direct-message-rooms',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        queryParameters: {
          'page': '0',
          'size': '10',
          'celperUserIdx': data['celperUserIdx'].toString(),
          'celperIdx': data['celperIdx'].toString(),
          'requestFormIdx': data['requestFormIdx'].toString(),
        },
      );
    } catch (e) {
      Logger().e("getDirectMessageRooms error: $e");
      return null;
    }
  }

  Future<Response?> deleteDirectMessageRooms(int idx) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        '/api/direct-message-rooms/$idx',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("deleteDirectMessageRooms error: $e");
      return null;
    }
  }

  Future<Response?> getDirectMessages(int page, int size, int roomIdx) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/direct-message-rooms/$roomIdx',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        queryParameters: {
          'page': page.toString(),
          'size': size.toString(),
          'sort': 'registerDate,DESC',
        },
      );
    } catch (e) {
      Logger().e("getDirectMessages error: $e");
      return null;
    }
  }

  Future<Response?> postDirectMessage(
      int roomIdx, Map<String, dynamic> data) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/direct-message-rooms/$roomIdx',
        data: data,
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } catch (e) {
      Logger().e("postDirectMessage error: $e");
      return null;
    }
  }
}

// // DM 서버 URL 설정
// const String dmServer = "https://your-dm-server-url.com";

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

// // DM 방 생성
// Future<http.Response?> postDirectMessageRooms(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$dmServer/api/direct-message-rooms');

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
//     print("postDirectMessageRooms 에러: $e");
//     return null;
//   }
// }

// // DM 방 정보 수정
// Future<http.Response?> putDirectMessageRooms(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri =
//         Uri.parse('$dmServer/api/direct-message-rooms/${data['roomIdx']}');

//     final response = await http.put(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//       body: jsonEncode({
//         'channelName': data['channelName'],
//         'agoraToken': data['agoraToken'],
//       }),
//     );

//     return response;
//   } catch (e) {
//     print("putDirectMessageRooms 에러: $e");
//     return null;
//   }
// }

// // DM 방 목록 조회
// Future<http.Response?> getDirectMessageRooms(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$dmServer/api/direct-message-rooms').replace(
//       queryParameters: {
//         'page': '0',
//         'size': '10',
//         'celperUserIdx': data['celperUserIdx'].toString(),
//         'celperIdx': data['celperIdx'].toString(),
//         'requestFormIdx': data['requestFormIdx'].toString(),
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
//     print("getDirectMessageRooms 에러: $e");
//     return null;
//   }
// }

// // DM 방 삭제
// Future<http.Response?> deleteDirectMessageRooms(int idx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$dmServer/api/direct-message-rooms/$idx');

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
//     print("deleteDirectMessageRooms 에러: $e");
//     return null;
//   }
// }

// // DM 채팅 목록 가져오기
// Future<http.Response?> getDirectMessages(
//     int page, int size, int roomIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri =
//         Uri.parse('$dmServer/api/direct-message-rooms/$roomIdx').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': size.toString(),
//         'sort': 'registerDate,DESC',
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
//     print("getDirectMessages 에러: $e");
//     return null;
//   }
// }

// // DM 채팅 등록
// Future<http.Response?> postDirectMessage(
//     int roomIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$dmServer/api/direct-message-rooms/$roomIdx');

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
//     print("postDirectMessage 에러: $e");
//     return null;
//   }
// }
