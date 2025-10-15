import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FollowService {
  final ApiClient apiClient;
  // final Dio apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  FollowService({required this.apiClient});

  Future<String?> _getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: 'accessToken');
      return token;
    } catch (e) {
      print("Error retrieving access token: $e");
      return null;
    }
  }

  // Follow List API
  Future<Response?> getFollowList(int page, String sort, int celperIdx,
      {bool isFollower = true}) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      final queryParameters = {
        'page': page.toString(),
        'size': '10',
        'sort': sort,
        isFollower ? 'targetCelperIdx' : 'followCelperIdx':
            celperIdx.toString(),
      };

      return await apiClient.get(
        '/api/celpers/follows',
        queryParameters: queryParameters,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
      );
    } catch (e) {
      print("getFollowList error: $e");
      return null;
    }
  }

  // Check Follow API
  Future<Response?> getFollowCheck(int userInfoIdx, int celperIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      final queryParameters = {
        'followCelperIdx': userInfoIdx.toString(),
        'targetCelperIdx': celperIdx.toString(),
      };

      return await apiClient.get(
        '/api/celpers/follows',
        queryParameters: queryParameters,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },

        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("getFollowCheck error: $e");
      return null;
    }
  }

  // Add Follow API
  Future<Response?> postFollow(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/celpers/follows',
        data: data,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("postFollow error: $e");
      return null;
    }
  }

  // Delete Follow API
  Future<Response?> deleteFollow(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        '/api/celpers/follows',
        data: data,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("deleteFollow error: $e");
      return null;
    }
  }

  // Memo APIs
  Future<Response?> postCelperMemo(int celperFollowIdx, String content) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.post(
        '/api/celpers/follows/$celperFollowIdx/memos',
        data: {'content': content},
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("postCelperMemo error: $e");
      return null;
    }
  }

  Future<Response?> getCelperMemo(
      int size, int page, String? sort, int celperFollowIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      final queryParameters = {
        'page': page.toString(),
        'size': size.toString(),
        if (sort != null) 'sort': sort,
      };

      return await apiClient.get(
        '/api/celpers/follows/$celperFollowIdx/memos',
        queryParameters: queryParameters,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("getCelperMemo error: $e");
      return null;
    }
  }

  Future<Response?> deleteCelperMemo(int celperFollowIdx, int memoIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token is missing");

      return await apiClient.delete(
        '/api/celpers/follows/$celperFollowIdx/memos/$memoIdx',
        headers: {
          'Authorization': 'Bearer $accessToken',
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
        },
        // options: Options(
        //   headers: {
        //     'Authorization': 'Bearer $accessToken',
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //   },
        // ),
      );
    } catch (e) {
      print("deleteCelperMemo error: $e");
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

// // 팔로워 조회 (나를 응원하는 사람)
// Future<http.Response?> getFollower(int page, String sort, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/follows').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': sort,
//         'targetCelperIdx': celperIdx.toString(),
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
//     print("getFollower 에러: $e");
//     return null;
//   }
// }

// // 팔로잉 조회 (내가 응원하는 사람)
// Future<http.Response?> getFollow(int page, String sort, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/follows').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': '10',
//         'sort': sort,
//         'followCelperIdx': celperIdx.toString(),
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
//     print("getFollow 에러: $e");
//     return null;
//   }
// }

// // 팔로우 등록
// Future<http.Response?> postFollow(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/follows');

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
//     print("postFollow 에러: $e");
//     return null;
//   }
// }

// // 팔로우 여부 확인
// Future<http.Response?> getFollowCheck(int userInfoIdx, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/follows').replace(
//       queryParameters: {
//         'followCelperIdx': userInfoIdx.toString(),
//         'targetCelperIdx': celperIdx.toString(),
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
//     print("getFollowCheck 에러: $e");
//     return null;
//   }
// }

// // 팔로우 취소
// Future<http.Response?> deleteAccountCheer(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/follows');

//     final response = await http.delete(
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
//     print("deleteAccountCheer 에러: $e");
//     return null;
//   }
// }

// // 메모 등록
// Future<http.Response?> postCelperMemo(
//     int celperFollowIdx, String content) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri =
//         Uri.parse('$serverUrl/api/celpers/follows/$celperFollowIdx/memos');

//     final response = await http.post(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $accessToken',
//       },
//       body: jsonEncode({'content': content}),
//     );

//     return response;
//   } catch (e) {
//     print("postCelperMemo 에러: $e");
//     return null;
//   }
// }

// // 메모 목록 조회
// Future<http.Response?> getCelperMemo(
//     int size, int page, String sort, int celperFollowIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri =
//         Uri.parse('$serverUrl/api/celpers/follows/$celperFollowIdx/memos')
//             .replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': size.toString(),
//         'sort': sort,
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
//     print("getCelperMemo 에러: $e");
//     return null;
//   }
// }

// // 메모 삭제
// Future<http.Response?> deleteCelperMemo(int celperFollowIdx, int idx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri =
//         Uri.parse('$serverUrl/api/celpers/follows/$celperFollowIdx/memos/$idx');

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
//     print("deleteCelperMemo 에러: $e");
//     return null;
//   }
// }
