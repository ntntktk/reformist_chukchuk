import 'package:dio/dio.dart';
import 'package:lms_app/_celping/data/_base/api.dart';

// import 'package:your_project/services/api_client.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ReviewBlockService {
  final ApiClient apiClient;
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  ReviewBlockService({required this.apiClient});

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

  static const String endpoint = '/api/celpers/reviews/blocks';

  /// Fetch Large Activity Field by query parameters
  Future<Response?> getReviewBlocks(int page, int celperIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("No access token found.");

      return await apiClient.get(
        endpoint,
        queryParameters: {
          'page': page.toString(),
          'size': '10',
          'sort': 'registerDate,DESC',
          'celperIdx': celperIdx.toString(),
        },
        // headers: {
        //   'Authorization': 'Bearer $accessToken',
        // },
      );
    } catch (e) {
      print("getLargeActivityField error: $e");
      return null;
    }
  }

  // Get Review Blocks
  // static Future<http.Response?> getReviewBlocks(int page, int celperIdx) async {
  //   return await ApiClient.getRequest(endpoint, queryParameters: {
  //     'page': page.toString(),
  //     'size': '10',
  //     'sort': 'registerDate,DESC',
  //     'celperIdx': celperIdx.toString(),
  //   });
  // }

  // Create Review Block
  Future<Response?> createReviewBlock(Map<String, dynamic> data) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("No access token found.");

      return await apiClient.get(
        endpoint,
        queryParameters: data,
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
    } catch (e) {
      print("getReviewBlocks error: $e");
      return null;
    }
  }

  // Delete Review Block
  Future<Response?> deleteReviewBlock(int blockIdx) async {
    try {
      String? accessToken = await _getAccessToken();
      if (accessToken == null) throw Exception("No access token found.");

      return await apiClient.delete(
        '$endpoint/$blockIdx',
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
    } catch (e) {
      print("deleteReviewBlock error: $e");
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

// // 리뷰 블록 조회
// Future<http.Response?> getReviewBlock(int page, int celperIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/reviews/blocks').replace(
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
//     print("getReviewBlock 에러: $e");
//     return null;
//   }
// }

// // 리뷰 블록 생성
// Future<http.Response?> postReviewBlock(Map<String, dynamic> data) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/reviews/blocks');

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
//     print("postReviewBlock 에러: $e");
//     return null;
//   }
// }

// // 리뷰 블록 삭제
// Future<http.Response?> deleteReviewBlock(int blockIdx) async {
//   try {
//     String? accessToken = await getAccessToken();
//     if (accessToken == null) throw Exception("토큰이 없습니다.");

//     final uri = Uri.parse('$serverUrl/api/celpers/reviews/blocks/$blockIdx');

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
//     print("deleteReviewBlock 에러: $e");
//     return null;
//   }
// }
