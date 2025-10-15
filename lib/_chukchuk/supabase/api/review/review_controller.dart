import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/review/review_service.dart';

/// **📌 ReviewService Provider**
final reviewServiceProvider = Provider<ReviewService>((ref) {
  return ReviewService();
});

/// **📌 특정 멘토의 리뷰 목록 Provider**
final mentorReviewsProvider =
    FutureProvider.family<List<CoffeeChatReview>, int>((ref, mentorIdx) async {
  final reviewService = ref.watch(reviewServiceProvider);
  return await reviewService.getMentorReviews(mentorIdx);
});

/// **📌 ReviewController Provider**
final reviewControllerProvider =
    StateNotifierProvider<ReviewController, AsyncValue<List<CoffeeChatReview>>>(
        (ref) {
  final reviewService = ref.watch(reviewServiceProvider);
  return ReviewController(reviewService);
});

/// 📌 멘토 리뷰 통계 Provider
final mentorReviewSummaryProvider =
    FutureProvider.family<Map<String, dynamic>, int>((ref, mentorIdx) async {
  final service = ref.watch(reviewServiceProvider);
  return await service.getMentorReviewSummary(mentorIdx);
});

/// 📌 특정 리뷰 존재 여부 Provider
final hasReviewProvider =
    FutureProvider.family<bool, (int sessionIdx, int menteeIdx)>(
        (ref, args) async {
  final service = ref.watch(reviewServiceProvider);
  return await service.hasReview(sessionIdx: args.$1, menteeIdx: args.$2);
});

/// **📌 리뷰 컨트롤러**
class ReviewController
    extends StateNotifier<AsyncValue<List<CoffeeChatReview>>> {
  final ReviewService reviewService;

  ReviewController(this.reviewService) : super(const AsyncValue.loading());

  /// 📌 특정 멘토의 리뷰 불러오기
  Future<void> fetchMentorReviews(int mentorIdx) async {
    state = const AsyncValue.loading();
    try {
      final reviews = await reviewService.getMentorReviews(mentorIdx);
      state = AsyncValue.data(reviews);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// 📌 리뷰 등록
  Future<bool> addReview({
    required int mentorIdx,
    required int menteeIdx,
    required String content,
    required double rating,
    required int sessionIdx,
  }) async {
    try {
      final success = await reviewService.addReview(
        mentorIdx: mentorIdx,
        menteeIdx: menteeIdx,
        content: content,
        rating: rating,
        sessionIdx: sessionIdx,
      );
      if (success) {
        await fetchMentorReviews(mentorIdx);
      }
      return success;
    } catch (e) {
      return false;
    }
  }

  /// 📌 리뷰 메타 포함 조회
  Future<List<CoffeeChatReview>> fetchReviewsWithMeta({
    int? mentorIdx,
    int? menteeIdx,
    int? requestFormIdx,
    int? limit,
    int? offset,
  }) async {
    try {
      return await reviewService.getReviewsWithMeta(
        mentorIdx: mentorIdx,
        menteeIdx: menteeIdx,
        requestFormIdx: requestFormIdx,
        limit: limit,
        offset: offset,
      );
    } catch (e) {
      return [];
    }
  }

  /// 📌 멘티가 남긴 리뷰 목록
  Future<List<CoffeeChatReview>> fetchReviewsByMentee(int menteeIdx) async {
    try {
      return await reviewService.getReviewsByMentee(menteeIdx);
    } catch (e) {
      return [];
    }
  }

  /// 📌 리뷰 페이징
  Future<List<CoffeeChatReview>> paginateReviews({
    required int mentorIdx,
    required int page,
    int pageSize = 10,
  }) async {
    return await reviewService.paginateReviews(
      mentorIdx: mentorIdx,
      page: page,
      pageSize: pageSize,
    );
  }

  /// 📌 정렬 리뷰 (평점 or 날짜)
  Future<List<CoffeeChatReview>> sortReviews({
    required int mentorIdx,
    required String sortBy,
  }) async {
    return await reviewService.sortReviews(
      mentorIdx: mentorIdx,
      sortBy: sortBy,
    );
  }

  /// 📌 리뷰 삭제
  Future<bool> deleteReview(String reviewId, int mentorIdx) async {
    try {
      final success = await reviewService.deleteReview(reviewId);
      if (success) {
        await fetchMentorReviews(mentorIdx);
      }
      return success;
    } catch (e) {
      return false;
    }
  }

  /// 📌 리뷰 수정
  Future<bool> updateReview({
    required String reviewId,
    String? content,
    double? rating,
    required int mentorIdx,
  }) async {
    try {
      final success = await reviewService.updateReview(
        reviewId: reviewId,
        content: content,
        rating: rating,
      );
      if (success) {
        await fetchMentorReviews(mentorIdx);
      }
      return success;
    } catch (e) {
      return false;
    }
  }
}

// class ReviewController
//     extends StateNotifier<AsyncValue<List<CoffeeChatReview>>> {
//   final ReviewService reviewService;

//   ReviewController(this.reviewService) : super(const AsyncValue.loading());

//   /// **📌 특정 멘토의 리뷰 불러오기**
//   Future<void> fetchMentorReviews(int mentorIdx) async {
//     state = const AsyncValue.loading();
//     try {
//       final reviews = await reviewService.getMentorReviews(mentorIdx);
//       state = AsyncValue.data(reviews);
//       Logger().i("✅ 멘토 리뷰 가져오기 성공 (${reviews.length}개)");
//     } catch (e) {
//       Logger().e("❌ 멘토 리뷰 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **📌 리뷰 등록**
//   Future<bool> addReview({
//     required int mentorIdx,
//     required int menteeIdx,
//     required String content,
//     required double rating,
//     required int sessionIdx,
//   }) async {
//     try {
//       final success = await reviewService.addReview(
//         mentorIdx: mentorIdx,
//         menteeIdx: menteeIdx,
//         content: content,
//         rating: rating,
//         sessionIdx: sessionIdx,
//       );

//       if (success) {
//         Logger().i("✅ 리뷰 등록 성공");
//         await fetchMentorReviews(mentorIdx); // 등록 후 목록 갱신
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
