import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class MessageService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  MessageService({required this.apiClient});

  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // 쪽지 목록 조회
  Future<Response?> getMessages(int roomIdx, int page) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get('/api/note-rooms/$roomIdx', queryParameters: {
        'page': page.toString(),
        'size': '10',
        'sort': 'registerDate,DESC',
      }, headers: {
        'Authorization': 'Bearer $accessToken'
      }
          // options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
          );
    } catch (e) {
      print("getMessages error: $e");
      return null;
    }
  }

  // 쪽지 등록
  Future<Response?> postMessage(int roomIdx, Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post('/api/note-rooms/$roomIdx', data: {
        'writeCelperIdx': data['writeCelperIdx'],
        'message': data['message'],
      }, headers: {
        'Authorization': 'Bearer $accessToken'
      }
          // options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
          );
    } catch (e) {
      print("postMessage error: $e");
      return null;
    }
  }

  // 쪽지 방 목록 조회
  Future<Response?> getMessageRooms(
      int page, String type, int celperUserIdx, int celperIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.get('/api/note-rooms', queryParameters: {
        'page': page.toString(),
        'size': '10',
        'sort': 'registerDate,DESC',
        'type': type,
        'celperUserIdx': celperUserIdx.toString(),
        'celperIdx': celperIdx.toString(),
      }, headers: {
        'Authorization': 'Bearer $accessToken'
      }
          // options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
          );
    } catch (e) {
      print("getMessageRooms error: $e");
      return null;
    }
  }

  // 쪽지 룸 삭제
  Future<Response?> deleteMessageRoom(int idx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.delete('/api/note-rooms/$idx',
          headers: {'Authorization': 'Bearer $accessToken'}
          // options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
          );
    } catch (e) {
      print("deleteMessageRoom error: $e");
      return null;
    }
  }

  // 쪽지 룸 생성
  Future<Response?> postMessageRoom(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post('/api/note-rooms/', data: {
        'celperUserIdx': data['celperUserIdx'],
        'celperIdx': data['celperIdx'],
      }, headers: {
        'Authorization': 'Bearer $accessToken'
      }
          // options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
          );
    } catch (e) {
      print("postMessageRoom error: $e");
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

// // 쪽지 목록 조회
// Future<http.Response?> getMessages(int roomIdx, int page) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/note-rooms/$roomIdx').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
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
//     print("getMessages 에러: $e");
//     return null;
//   }
// }

// // 쪽지 등록
// Future<http.Response?> postMessage(
//     int roomIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/note-rooms/$roomIdx');

//     final response = await http.post(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//       body: jsonEncode({
//         'writeCelperIdx': data['writeCelperIdx'],
//         'message': data['message'],
//       }),
//     );

//     return response;
//   } catch (e) {
//     print("postMessage 에러: $e");
//     return null;
//   }
// }

// // 쪽지 방 목록 조회
// Future<http.Response?> getMessageRooms(
//     int page, String type, int celperUserIdx, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/note-rooms').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': 'registerDate,DESC',
//         'type': type,
//         'celperUserIdx': celperUserIdx.toString(),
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
//     print("getMessageRooms 에러: $e");
//     return null;
//   }
// }

// // 쪽지 룸 삭제
// Future<http.Response?> deleteMessageRoom(int idx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/note-rooms/$idx');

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
//     print("deleteMessageRoom 에러: $e");
//     return null;
//   }
// }

// // 쪽지 룸 생성
// Future<http.Response?> postMessageRoom(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/note-rooms/');

//     final response = await http.post(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//       body: jsonEncode({
//         'celperUserIdx': data['celperUserIdx'],
//         'celperIdx': data['celperIdx'],
//       }),
//     );

//     return response;
//   } catch (e) {
//     print("postMessageRoom 에러: $e");
//     return null;
//   }
// }
