import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/review/review_repository.dart';

class ReviewService {
  final ReviewRepository reviewRepository = ReviewRepository();

  /// ✅ 기본 리뷰 등록
  Future<bool> addReview({
    required int mentorIdx,
    required int menteeIdx,
    required String content,
    required double rating,
    required int sessionIdx,
  }) async {
    return await reviewRepository.addReview(
      mentorIdx: mentorIdx,
      menteeIdx: menteeIdx,
      content: content,
      rating: rating,
      sessionIdx: sessionIdx,
    );
  }

  /// ✅ 단일 리뷰 조회
  Future<CoffeeChatReview?> getReview(String reviewId) async {
    return await reviewRepository.getReview(reviewId);
  }

  /// ✅ 멘토 리뷰 전체 조회
  Future<List<CoffeeChatReview>> getMentorReviews(int mentorIdx) async {
    return await reviewRepository.getMentorReviews(mentorIdx);
  }

  /// ✅ 특정 세션 리뷰 목록
  Future<List<CoffeeChatReview>> getReviewsBySession(int sessionIdx) async {
    return await reviewRepository.getReviewsBySession(sessionIdx);
  }

  /// ✅ 리뷰 존재 여부 확인
  Future<bool> hasReview({
    required int sessionIdx,
    required int menteeIdx,
  }) async {
    return await reviewRepository.hasReview(
      sessionIdx: sessionIdx,
      menteeIdx: menteeIdx,
    );
  }

  /// ✅ 리뷰 메타 포함 조회
  Future<List<CoffeeChatReview>> getReviewsWithMeta({
    int? mentorIdx,
    int? menteeIdx,
    int? requestFormIdx,
    int? limit,
    int? offset,
  }) async {
    return await reviewRepository.getReviewsWithMeta(
      mentorIdx: mentorIdx,
      menteeIdx: menteeIdx,
      requestFormIdx: requestFormIdx,
      limit: limit,
      offset: offset,
    );
  }

  /// ✅ 특정 멘티의 리뷰 조회 (마이페이지 등)
  Future<List<CoffeeChatReview>> getReviewsByMentee(int menteeIdx) async {
    return await reviewRepository.getReviewsByMentee(menteeIdx);
  }

  /// ✅ 멘토 리뷰 페이징 조회
  Future<List<CoffeeChatReview>> paginateReviews({
    required int mentorIdx,
    required int page,
    int pageSize = 10,
  }) async {
    return await reviewRepository.paginateReviews(
      mentorIdx: mentorIdx,
      page: page,
      pageSize: pageSize,
    );
  }

  /// ✅ 정렬된 리뷰 조회 (rating/date)
  Future<List<CoffeeChatReview>> sortReviews({
    required int mentorIdx,
    required String sortBy,
  }) async {
    return await reviewRepository.sortReviews(
      mentorIdx: mentorIdx,
      sortBy: sortBy,
    );
  }

  /// ✅ 리뷰 통계
  Future<Map<String, dynamic>> getMentorReviewSummary(int mentorIdx) async {
    return await reviewRepository.getMentorReviewSummary(mentorIdx);
  }

  /// ✅ 리뷰 수정
  Future<bool> updateReview({
    required String reviewId,
    String? content,
    double? rating,
  }) async {
    return await reviewRepository.updateReview(
      reviewId: reviewId,
      content: content,
      rating: rating,
    );
  }

  /// ✅ 리뷰 삭제
  Future<bool> deleteReview(String reviewId) async {
    return await reviewRepository.deleteReview(reviewId);
  }
}
