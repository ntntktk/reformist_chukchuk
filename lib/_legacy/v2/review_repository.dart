// import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// import 'package:logger/logger.dart';

// class ReviewRepository {
//   final ApiClient apiClient = ApiClient();

//   /// **📌 특정 멘토의 리뷰 가져오기**
//   Future<List<CoffeeChatReview>> getMentorReviews(String mentorId) async {
//     try {
//       final response =
//           await apiClient.get('/reviews', queryParams: {'mentor_id': mentorId});

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         return data.map((review) => CoffeeChatReview.fromJson(review)).toList();
//       } else {
//         throw Exception("리뷰 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 리뷰 가져오기 실패: $e");
//       return [];
//     }
//   }

//   /// **📌 리뷰 등록**
//   Future<bool> addReview({
//     required String mentorId,
//     required String menteeId,
//     required String content,
//     required double rating,
//     required String sessionId,
//   }) async {
//     try {
//       final response = await apiClient.post('/reviews/create', data: {
//         // final response = await apiClient.post('/reviews/add', data: {
//         'mentor_id': mentorId,
//         'mentee_id': menteeId,
//         'content': content,
//         'rating': rating,
//         'session_id': sessionId,
//       });

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Logger().i("✅ 리뷰 등록 성공");
//         return true;
//       }
//       return false;
//     } catch (e) {
//       Logger().e("❌ 리뷰 등록 실패: $e");
//       return false;
//     }
//   }
// }
