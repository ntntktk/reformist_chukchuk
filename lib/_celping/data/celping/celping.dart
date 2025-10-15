import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
// import 'api_client.dart'; // ApiClient를 가져옵니다.
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  AuthService({required this.apiClient});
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

  // Future<String?> _getAccessToken() async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     return prefs.getString('accessToken');
  //   } catch (e) {
  //     print("토큰을 가져오는 중 오류 발생: $e");
  //     return null;
  //   }
  // }

  Future<Response?> login(String username, String password) async {
    try {
      final data = {
        'username': username,
        'password': password,
        'grant_type': 'password',
      };

      return await apiClient.post(
        '/oauth/token',
        data: data,
        // queryParameters: {
        headers: {
          'Authorization': 'Basic Y2VscGluZzpjZWxwaW5n',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e) {
      print("login 에러: $e");
      return null;
    }
  }

  Future<Response?> join(Map<String, dynamic> celper) async {
    try {
      return await apiClient.post(
        '/api/celpers',
        data: celper,
        // queryParameters: {
        //   // headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        // },
      );
    } catch (e) {
      print("join 에러: $e");
      return null;
    }
  }

// Update this in AuthService
  Future<Response?> postCelperTempEmail(Map<String, dynamic> data) async {
    try {
      return await apiClient.post(
        '/api/celpers/temp/email',
        data: data,
        // queryParameters: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        // },
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        // }),
      );
    } catch (e) {
      print("postCelperTempEmail 에러: $e");
      return null;
    }
  }

  Future<Response?> socialLogin(String socialType, String token) async {
    try {
      final data = {
        'socialType': socialType,
        'token': token,
      };

      return await apiClient.post(
        '/api/social/login',
        data: data,
        queryParameters: {
          // headers: {
          'Content-Type': 'application/json',
        },
      );
    } catch (e) {
      print("socialLogin 에러: $e");
      return null;
    }
  }

  Future<Response?> getCelperByIdx(int celperIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("토큰이 없습니다.");

      return await apiClient.get(
        '/api/celpers/$celperIdx',
        token: accessToken,
        // queryParameters: {
        //   // headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $accessToken',
        // },
      );
    } catch (e) {
      print("getCelperByIdx 에러: $e");
      return null;
    }
  }

  Future<Response?> checkEmailAuthCode(Map<String, dynamic> data) async {
    Logger().d('Data: $data');
    try {
      return await apiClient.put(
        '/api/celpers/ckeck/email/code',
        // '/api/celpers/check/email/code',
        data: data,
        // queryParameters: {
        //   // headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        // },
      );
    } on DioException catch (e) {
      print("checkEmailAuthCode 에러: $e");
      // if (e.response?.statusCode == 500) {
      //   throw Exception('Server error: Unable to process the request.');
      // }
      return null;
    }
  }

  Future<Response?> postCelperFiles(
      int celperIdx, Map<String, String> celperFileDto) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("토큰이 없습니다.");

      return await apiClient.upload(
        '/api/celpers/$celperIdx/files',
        fields: celperFileDto,
        headers: {
          'X-API-VERSION': '1',
          'Authorization': 'Bearer $accessToken',
        },
      );
    } catch (e) {
      print("postCelperFiles 에러: $e");
      return null;
    }
  }

  // Future<Response?> postCelperFiles(
  //     int celperIdx, Map<String, String> celperFileDto) async {
  //   try {
  //     String? accessToken = await _getAccessToken();
  //     if (accessToken == null) throw Exception("토큰이 없습니다.");

  //     return await apiClient.upload(
  //       '/api/celpers/$celperIdx/files',
  //       fields: celperFileDto,
  //       headers: {
  //         'X-API-VERSION': '1',
  //         'Authorization': 'Bearer $accessToken',
  //       },
  //     );
  //   } catch (e) {
  //     print("postCelperFiles 에러: $e");
  //     return null;
  //   }
  // }

  Future<Response?> kakaoLogin(String requestCode) async {
    try {
      final queryParameters = {
        'grant_type': 'authorization_code',
        'client_id': 'b1050cb7a2e6a8c5cdeb20ce3b39e964',
        'code': requestCode,
      };

      return await apiClient.post(
        '/oauth/token',
        queryParameters: queryParameters,
      );
    } catch (e) {
      print("kakaoLogin 에러: $e");
      return null;
    }
  }

  Future<Response?> putCelperInfoByIdx(
      int idx, Map<String, dynamic> profile) async {
    try {
      // Retrieve the access token
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? accessToken = prefs.getString('accessToken');

      if (accessToken == null) {
        throw Exception("Access token not found");
      }

      // Make the PUT request
      return await apiClient.put(
        '/api/celpers/$idx',
        data: profile,
        token: accessToken,
        // options: Options(
        //   headers: {
        //     'X-API-VERSION': '1',
        //     'Content-Type': 'application/json',
        //     'Authorization': 'Bearer $accessToken',
        //   },
        // ),
      );
    } catch (e) {
      print("putCelperInfoByIdx 에러: $e");
      return null;
    }
  }

  Future<Response?> putCelperActivityTimeByIdx(
      int idx, Map<String, dynamic> activityTime) async {
    try {
      // Retrieve the access token
      final String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("Access token not found");

      // Make the PUT request
      return await apiClient.put(
        '/api/celpers/$idx/activity',
        data: activityTime,
        token: accessToken,
      );
    } catch (e) {
      Logger().e("putCelperActivityTimeByIdx 에러: $e");
      return null;
    }
  }

  Future<bool> sendTempPassword(String name,
      {String? email, String? phoneNumber}) async {
    try {
      final Map<String, dynamic> data =
          phoneNumber == null ? {'email': email} : {'phoneNumber': phoneNumber};

      final String endpoint = '/api/celpers/$name/temp/password';

      final response = await apiClient.put(
        endpoint,
        data: data,
        // options: Options(headers: {
        //   'X-API-VERSION': '1',
        //   'Content-Type': 'application/json',
        // }),
      );

      // 상태 코드가 200이면 성공으로 간주
      return response.statusCode == 200;
    } on DioException catch (e) {
      Logger().e("sendTempPassword 에러: $e");
      return false;
    } catch (e) {
      Logger().e("Unexpected 에러: $e");
      return false;
    }
  }

  // Future<Response?> sendTempPassword(String name,
  //     {String? email, String? phoneNumber}) async {
  //   try {
  //     final Map<String, dynamic> data =
  //         phoneNumber == null ? {'email': email} : {'phoneNumber': phoneNumber};

  //     // API 엔드포인트 설정
  //     final String endpoint = '/api/celpers/$name/temp/password';

  //     // API 요청
  //     return await apiClient.put(
  //       endpoint,
  //       data: data,
  //       // options: Options(headers: {
  //       //   'X-API-VERSION': '1',
  //       //   'Content-Type': 'application/json',
  //       // }),
  //     );
  //   } on DioException catch (e) {
  //     Logger().e("sendTempPassword 에러: $e");
  //     if (e.response != null) {
  //       Logger().e("Response data: ${e.response?.data}");
  //     }
  //     return null;
  //   } catch (e) {
  //     Logger().e("Unexpected 에러: $e");
  //     return null;
  //   }
  // }
}

// // 서버 URL 설정
// const String serverUrl = "https://your-server-url.com";
// const String kakaoAuthUrl = "https://kauth.kakao.com/oauth/token";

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

// // 로그인 요청
// Future<http.Response?> login(String username, String password) async {
//   try {
//     final uri = Uri.parse('$serverUrl/oauth/token');

//     final response = await http.post(
//       uri,
//       headers: {
//         'Authorization': 'Basic xxxx',
//         'Content-Type': 'application/x-www-form-urlencoded',
//       },
//       body: {
//         'username': username,
//         'password': password,
//         'grant_type': 'password',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("login 에러: $e");
//     return null;
//   }
// }

// // 회원가입 요청
// Future<http.Response?> join(Map<String, dynamic> celper) async {
//   try {
//     final uri = Uri.parse('$serverUrl/api/celpers');

//     final response = await http.post(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//       },
//       body: jsonEncode(celper),
//     );

//     return response;
//   } catch (e) {
//     print("join 에러: $e");
//     return null;
//   }
// }

// // 소셜 로그인
// Future<http.Response?> socialLogin(String socialType, String token) async {
//   try {
//     final uri = Uri.parse('$serverUrl/api/social/login');

//     final response = await http.post(
//       uri,
//       headers: {
//         'Content-Type': 'application/json',
//       },
//       body: jsonEncode({
//         'socialType': socialType,
//         'token': token,
//       }),
//     );

//     return response;
//   } catch (e) {
//     print("socialLogin 에러: $e");
//     return null;
//   }
// }

// // 특정 Celper 조회
// Future<http.Response?> getCelperByIdx(int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx');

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
//     print("getCelperByIdx 에러: $e");
//     return null;
//   }
// }

// // 이메일 인증코드 확인
// Future<http.Response?> checkEmailAuthCode(Map<String, dynamic> data) async {
//   try {
//     final uri = Uri.parse('$serverUrl/api/celpers/ckeck/email/code');

//     final response = await http.put(
//       uri,
//       headers: {
//         'X-API-VERSION': '1',
//         'Content-Type': 'application/json',
//       },
//       body: jsonEncode(data),
//     );

//     return response;
//   } catch (e) {
//     print("checkEmailAuthCode 에러: $e");
//     return null;
//   }
// }

// // 파일 업로드
// Future<http.Response?> postCelperFiles(
//     int celperIdx, Map<String, String> celperFileDto) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/files');

//     final request = http.MultipartRequest('POST', uri)
//       ..headers.addAll({
//         'X-API-VERSION': '1',
//         'Authorization': 'Bearer $accessToken',
//       })
//       ..fields.addAll(celperFileDto);

//     final streamedResponse = await request.send();
//     return await http.Response.fromStream(streamedResponse);
//   } catch (e) {
//     print("postCelperFiles 에러: $e");
//     return null;
//   }
// }

// // 카카오 로그인
// Future<http.Response?> kakaoLogin(String requestCode) async {
//   try {
//     final uri = Uri.parse(kakaoAuthUrl).replace(
//       queryParameters: {
//         'grant_type': 'authorization_code',
//         'client_id': 'xxxx',
//         'code': requestCode,
//       },
//     );

//     final response = await http.post(uri);

//     return response;
//   } catch (e) {
//     print("kakaoLogin 에러: $e");
//     return null;
//   }
// }
