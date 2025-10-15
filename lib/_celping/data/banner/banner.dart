import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:logger/logger.dart';
import 'package:intl/intl.dart';

class BannerService {
  final ApiClient apiClient;
  // final Dio dio;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  BannerService({
    required this.apiClient,
    // required this.dio,
  });

  // 액세스 토큰 가져오기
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

  // 배너 데이터 가져오기
  Future<Response?> getBanner(String type, int size) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      final currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

      return await apiClient.get(
        // dio.get(
        '/api/banners',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        queryParameters: {
          'sort': 'startDate,asc',
          'page': '0',
          'size': size.toString(),
          'type': type,
          'currentDate': currentDate,
        },
      );
    } catch (e) {
      Logger().e("getBanner error: $e");
      return null;
    }
  }

  // 배너 구성 요소 가져오기
  Future<Response?> getBannerComponents(int page, int bannerIdx) async {
    try {
      final token = await _getAccessToken();
      if (token == null) throw Exception("Access token is missing");

      return await apiClient.get(
        '/api/banners/components',
        headers: {
          'X-API-VERSION': '1',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        queryParameters: {
          'sort': 'order,asc',
          'page': page.toString(),
          'size': '20',
          'bannerIdx': bannerIdx.toString(),
        },
      );
    } catch (e) {
      Logger().e("getBannerComponents error: $e");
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

// // 배너 데이터 가져오기
// // - 특정 타입(type)과 사이즈(size)에 따라 배너 목록 조회
// Future<http.Response?> getBanner(String type, int size) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

//     final uri = Uri.parse('$serverUrl/api/banners').replace(
//       queryParameters: {
//         'sort': 'startDate,asc',
//         'page': '0',
//         'size': size.toString(),
//         'type': type,
//         'currentDate': currentDate,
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
//     print("getBanner 에러: $e");
//     return null;
//   }
// }

// // 배너 구성 요소 가져오기
// // - 특정 페이지(page)와 배너 인덱스(bannerIdx)에 따라 배너 구성 요소 조회
// Future<http.Response?> getBannerComponents(int page, int bannerIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/banners/components').replace(
//       queryParameters: {
//         'sort': 'order,asc',
//         'page': page.toString(),
//         'size': '20',
//         'bannerIdx': bannerIdx.toString(),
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
//     print("getBannerComponents 에러: $e");
//     return null;
//   }
// }
