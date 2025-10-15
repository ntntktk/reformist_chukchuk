import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';

/// **📌 홈 레포지토리**
class CCHomeRepository {
  final ApiClient apiClient;

  CCHomeRepository(this.apiClient);

  /// **📌 전체 멘토 가져오기**
  Future<List<Mentor>> getAllMentors() async {
    final response = await apiClient.get('/mentors/all');
    return (response.data as List)
        .map((json) => Mentor.fromJson(json))
        .toList();
  }

  /// **📌 추천 멘토 가져오기**
  Future<List<Mentor>> getRecommendedMentors() async {
    final response = await apiClient.get('/mentors/recommended');
    return (response.data as List)
        .map((json) => Mentor.fromJson(json))
        .toList();
  }

  /// **📌 인기 멘토 가져오기**
  Future<List<Mentor>> getPopularMentors() async {
    final response = await apiClient.get('/mentors/popular');
    return (response.data as List)
        .map((json) => Mentor.fromJson(json))
        .toList();
  }

  Future<List<Mentor>> getMatchedMentors(String menteeId) async {
    final response = await apiClient.get('/mentors/matched', queryParams: {
      "menteeId": menteeId,
    });
    // await apiClient.get('/mentors/matched');
    return (response.data as List)
        .map((json) => Mentor.fromJson(json))
        .toList();
  }

  /// **📌 최신 리뷰 가져오기**
  Future<List<CoffeeChatReview>> getLatestReviews() async {
    final response = await apiClient.get('/reviews/latest');
    return (response.data as List)
        .map((json) => CoffeeChatReview.fromJson(json))
        .toList();
  }

  /// **📌 멘토 검색 API**
  Future<List<Mentor>> searchMentors(String query) async {
    final response =
        await apiClient.get('/mentors/search', queryParams: {"query": query});
    return (response.data as List)
        .map((json) => Mentor.fromJson(json))
        .toList();
  }

  /// **📌 멘토 필터링 API**
  Future<List<Mentor>> filterMentors(
      {String? company, String? jobTitle, int? experience}) async {
    final response = await apiClient.get('/mentors/filter', queryParams: {
      if (company != null) "company": company,
      if (jobTitle != null) "job_title": jobTitle,
      if (experience != null) "experience": experience.toString(),
    });

    return (response.data as List)
        .map((json) => Mentor.fromJson(json))
        .toList();
  }
}
