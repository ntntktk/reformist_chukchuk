// import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
// import 'package:lms_app/_chukchuk/supabase/api/review/review_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';

// class ReviewService {
//   final ReviewRepository reviewRepository = ReviewRepository();

//   /// **📌 특정 멘토의 리뷰 가져오기**
//   Future<List<CoffeeChatReview>> getMentorReviews(int mentorIdx) async {
//     return await reviewRepository.getMentorReviews(mentorId);
//   }

//   /// **📌 리뷰 등록**
//   Future<bool> addReview({
//     required String mentorId,
//     required String menteeId,
//     required String content,
//     required double rating,
//     required String sessionId,
//   }) async {
//     return await reviewRepository.addReview(
//       mentorId: mentorId,
//       menteeId: menteeId,
//       content: content,
//       rating: rating,
//       sessionId: sessionId,
//     );
//   }
// }
