// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/review/review_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// import 'package:logger/logger.dart';

// /// **📌 ReviewService Provider**
// final reviewServiceProvider = Provider<ReviewService>((ref) {
//   return ReviewService();
// });

// /// **📌 특정 멘토의 리뷰 목록 Provider**
// final mentorReviewsProvider =
//     FutureProvider.family<List<ReviewModel>, String>((ref, mentorId) async {
//   final reviewService = ref.watch(reviewServiceProvider);
//   return await reviewService.getMentorReviews(mentorId);
// });

// /// **📌 ReviewController Provider**
// final reviewControllerProvider =
//     StateNotifierProvider<ReviewController, AsyncValue<List<ReviewModel>>>(
//         (ref) {
//   final reviewService = ref.watch(reviewServiceProvider);
//   return ReviewController(reviewService);
// });

// /// **📌 리뷰 컨트롤러**
// class ReviewController extends StateNotifier<AsyncValue<List<ReviewModel>>> {
//   final ReviewService reviewService;

//   ReviewController(this.reviewService) : super(const AsyncValue.loading());

//   /// **📌 특정 멘토의 리뷰 불러오기**
//   Future<void> fetchMentorReviews(String mentorId) async {
//     state = const AsyncValue.loading();
//     try {
//       final reviews = await reviewService.getMentorReviews(mentorId);
//       state = AsyncValue.data(reviews);
//       Logger().i("✅ 멘토 리뷰 가져오기 성공 (${reviews.length}개)");
//     } catch (e) {
//       Logger().e("❌ 멘토 리뷰 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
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
//       final success = await reviewService.addReview(
//         mentorId: mentorId,
//         menteeId: menteeId,
//         content: content,
//         rating: rating,
//         sessionId: sessionId,
//       );

//       if (success) {
//         Logger().i("✅ 리뷰 등록 성공");
//         await fetchMentorReviews(mentorId); // 등록 후 목록 갱신
//       } else {
//         Logger().e("❌ 리뷰 등록 실패");
//       }
//       return success;
//     } catch (e) {
//       Logger().e("❌ 리뷰 등록 중 오류 발생: $e");
//       return false;
//     }
//   }
// }
