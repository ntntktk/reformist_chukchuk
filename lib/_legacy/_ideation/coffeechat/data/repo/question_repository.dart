// import 'package:dio/dio.dart';
// import 'package:lms_app/_legacy/_ideation/coffeechat/data/api_client.dart';
// // import 'api_client.dart';

// class QuestionRepository {
//   final ApiClient _apiClient = ApiClient();

//   Future<List<String>> fetchQuestions({int page = 1}) async {
//     try {
//       Response response = await _apiClient.get("/questions?page=$page");
//       List<dynamic> data = response.data["questions"];
//       return data.map((item) => item["title"].toString()).toList();
//     } catch (e) {
//       print("❌ 데이터 로드 실패: $e");
//       return [];
//     }
//   }
// }
