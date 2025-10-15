import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';
import 'package:logger/logger.dart';
// import 'api_client.dart'; // Ensure you have the `ApiClient` implementation
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CelperService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  final String kakaoServer =
      "https://dapi.kakao.com/v2/local/geo/coord2regioncode.json";
  final String kakaoApiKey = "fbcc90806345733e07c6a83dfb517722";

  CelperService({required this.apiClient});

  Future<String?> _getAccessToken() async {
    try {
      return await _secureStorage.read(key: 'accessToken');
    } catch (e) {
      Logger().e("Error reading token from secure storage: $e");
      return null;
    }
  }

  // Celper 데이터 검색
  Future<Response?> getCelperBySearchData(
      int size, int page, String? sort, Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("토큰이 없습니다.");

      return await apiClient.get(
        '/api/celpers/celpings',
        queryParameters: {
          'page': page.toString(),
          'size': size.toString(),
          'sort': sort ?? 'registerDate,DESC',
          'type': data['type'],
          'address': data['address'],
          'largeActivityField': data['largeActivityField'],
          'middleActivityField': data['middleActivityField'],
          'keyword': data['keyword'],
          'celperAlarm': data['celperAlarm'],
        },
        token: accessToken,
      );
    } catch (e) {
      Logger().e("getCelperBySearchData 에러: $e");
      return null;
    }
  }

  // Celper 주소 업데이트
  Future<Response?> putAddressByCelperIdx(
      int celperIdx, Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("토큰이 없습니다.");

      return await apiClient.put(
        '/api/celpers/$celperIdx/addresses',
        data: data,
        token: accessToken,
      );
    } catch (e) {
      Logger().e("putAddressByCelperIdx 에러: $e");
      return null;
    }
  }

  // 역 지오코딩
  Future<Response?> reverseGeo(double lat, double lon) async {
    try {
      return await apiClient.get(
        kakaoServer,
        queryParameters: {
          'x': lon.toString(),
          'y': lat.toString(),
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'KakaoAK $kakaoApiKey',
        },
      );
    } catch (e) {
      Logger().e("reverseGeo 에러: $e");
      return null;
    }
  }

  // Celper 삭제
  Future<Response?> deleteCelperByCelperIdx(int celperIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("토큰이 없습니다.");

      return await apiClient.delete(
        '/api/celpers/$celperIdx',
        token: accessToken,
      );
    } catch (e) {
      Logger().e("deleteCelperByCelperIdx 에러: $e");
      return null;
    }
  }

  Future<Response?> putRequestForm(int idx, Map<String, dynamic> data) async {
    try {
      // Retrieve access token using secure storage
      String? accessToken = await _getAccessToken();
      if (accessToken == null) {
        throw Exception("Access token is missing");
      }

      // Make the PUT request using ApiClient
      return await apiClient.put(
        '/api/request-forms/$idx',
        data: data,
        token: accessToken,
      );
    } catch (e) {
      Logger().e("Error in putRequestForm: $e");
      return null;
    }
  }

  // Future<Response?> putRequestForm(int idx, Map<String, dynamic> data) async {
  //   const storage = FlutterSecureStorage();
  //   try {
  //     // Retrieve access token from secure storage
  //     String? accessToken = await storage.read(key: 'accessToken');

  //     if (accessToken == null) {
  //       throw Exception("Access token is missing");
  //     }

  //     // API endpoint
  //     String url = '${config.server}/api/request-forms/$idx';

  //     // Set up Dio for the PUT request
  //     Dio dio = Dio();
  //     Response response = await dio.put(
  //       url,
  //       options: Options(
  //         headers: {
  //           'X-API-VERSION': '1',
  //           'Content-Type': 'application/json',
  //           'Authorization': 'Bearer $accessToken',
  //         },
  //       ),
  //       data: data,
  //     );

  //     return response;
  //   } catch (e) {
  //     print("Error in putRequestForm: $e");
  //     return null;
  //   }
  // }
}

// // 서버 URL 설정
// const String serverUrl = "https://your-server-url.com";
// const String kakaoServer =
//     "https://dapi.kakao.com/v2/local/geo/coord2regioncode.json";
// const String kakaoApiKey = "fbcc90806345733e07c6a83dfb517722";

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

// // Celper 데이터 검색
// // - 페이지 크기(size), 페이지 번호(page), 정렬(sort), 데이터(data)를 기준으로 검색
// Future<http.Response?> getCelperBySearchData(
//     int size, int page, String? sort, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/celpings').replace(
//       queryParameters: {
//         'page': page.toString(),
//         'size': size.toString(),
//         'sort': sort ?? 'registerDate,DESC',
//         'type': data['type'],
//         'address': data['address'],
//         'largeActivityField': data['largeActivityField'],
//         'middleActivityField': data['middleActivityField'],
//         'keyword': data['keyword'],
//         'celperAlarm': data['celperAlarm'],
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
//     print("getCelperBySearchData 에러: $e");
//     return null;
//   }
// }

// // Celper 주소 업데이트
// // - 특정 celperIdx에 해당하는 주소를 업데이트
// Future<http.Response?> putAddressByCelperIdx(
//     int celperIdx, Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/addresses');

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
//     print("putAddressByCelperIdx 에러: $e");
//     return null;
//   }
// }

// // 역 지오코딩
// // - 위도(lat), 경도(lon)를 사용해 주소 조회
// Future<http.Response?> reverseGeo(double lat, double lon) async {
//   try {
//     final uri = Uri.parse(kakaoServer).replace(
//       queryParameters: {
//         'x': lon.toString(),
//         'y': lat.toString(),
//       },
//     );

//     final response = await http.get(
//       uri,
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'KakaoAK $kakaoApiKey',
//       },
//     );

//     return response;
//   } catch (e) {
//     print("reverseGeo 에러: $e");
//     return null;
//   }
// }

// // Celper 삭제
// // - 특정 celperIdx에 해당하는 Celper를 삭제
// Future<http.Response?> deleteCelperByCelperIdx(int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx');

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
//     print("deleteCelperByCelperIdx 에러: $e");
//     return null;
//   }
// }
