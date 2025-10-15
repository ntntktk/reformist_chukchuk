import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/home/HomeRepository.dart';

/// **📌 홈 서비스 (비즈니스 로직 처리)**
class CCHomeService {
  final CCHomeRepository homeRepository;

  CCHomeService(this.homeRepository);

  /// **📌 전체 멘토 가져오기**
  Future<List<Mentor>> fetchAllMentors() async {
    return await homeRepository.getAllMentors();
  }

  /// **📌 추천 멘토 가져오기**
  Future<List<Mentor>> fetchRecommendedMentors() async {
    return await homeRepository.getRecommendedMentors();
  }

  /// **📌 인기 멘토 가져오기**
  Future<List<Mentor>> fetchPopularMentors() async {
    return await homeRepository.getPopularMentors();
  }

  /// **📌 매칭된 멘토 가져오기**
  Future<List<Mentor>> fetchMatchedMentors(String menteeId) async {
    return await homeRepository.getMatchedMentors(menteeId);
  }

  /// **📌 최신 리뷰 가져오기**
  Future<List<CoffeeChatReview>> fetchLatestReviews() async {
    return await homeRepository.getLatestReviews();
  }

  /// **📌 멘토 검색 (이름, 회사, 직무)**
  Future<List<Mentor>> searchMentors(String query) async {
    return await homeRepository.searchMentors(query);
  }

  /// **📌 멘토 필터링 (회사, 직무, 경력)**
  Future<List<Mentor>> filterMentors(
      {String? company, String? jobTitle, int? experience}) async {
    return await homeRepository.filterMentors(
        company: company, jobTitle: jobTitle, experience: experience);
  }
}
