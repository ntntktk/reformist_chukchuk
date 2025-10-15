import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/widget/match/profile/ReviewCard.dart';
import 'package:lms_app/_chukchuk/supabase/model/review.dart';

/// **📌 리뷰 목록 (`CCReviewCard` 리스트)**
class ReviewList extends StatelessWidget {
  final List<CoffeeChatReview> reviews;

  const ReviewList({super.key, required this.reviews});

  @override
  Widget build(BuildContext context) {
    // 🔹 리뷰 데이터가 비어있다면 더미 데이터 추가
    final List<CoffeeChatReview> displayReviews =
        reviews.isNotEmpty ? reviews : _generateDummyReviews();

    return Column(
      children:
          displayReviews.map((review) => CCReviewCard(review: review)).toList(),
    );
  }

  /// 📌 더미 리뷰 생성 함수 수정
  List<CoffeeChatReview> _generateDummyReviews() {
    return List.generate(
      10,
      (index) => CoffeeChatReview(
        idx: index,
        coffeeChatRequestFormIdx: 1000 + index,
        mentorIdx: 2000,
        menteeIdx: 3000 + index,
        content: '멘토님을 만난 뒤로 제 인생이 달라졌습니다... ($index)',
        rating: 4.5,
        registerDate: DateTime.now().subtract(Duration(days: index)),
      ),
    );
  }

  /// **📌 더미 리뷰 10개 생성**
  // List<CoffeeChatReview> _generateDummyReviews() {
  //   return List.generate(
  //     10,
  //     (index) => CoffeeChatReview(
  //       id: 'dummy_$index',
  //       mentorId: 'mentor_dummy',
  //       sessionId: 'session_dummy_$index',
  //       reviewerId: 'reviewer_dummy_$index',
  //       reviewerName: '감자바우 $index',
  //       company: '대기업',
  //       jobTitle: '인사팀',
  //       sessionDuration: 20,
  //       content: '멘토님을 만난 뒤로 제 인생이 달라졌습니다...',
  //       rating: 4.5,
  //       createdAt: DateTime.now().subtract(Duration(days: index)),
  //       updatedAt: DateTime.now().subtract(Duration(days: index)),
  //     ),
  //   );
  // }
}
