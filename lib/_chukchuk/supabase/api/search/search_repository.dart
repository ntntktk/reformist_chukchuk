import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:logger/logger.dart';

class SearchRepository {
  final ApiClient apiClient;

  SearchRepository({required this.apiClient});

  /// **📌 멘토 검색 및 필터링 (다중 선택 지원)**
  Future<List<Mentor>> searchMentors({
    String? query,
    Set<String>? jobs,
    Set<String>? careers,
    Set<String>? companies,
  }) async {
    try {
      final response = await apiClient.get('/search', queryParams: {
        'query': query,
        'jobs': jobs != null && jobs.isNotEmpty ? jobs.join(",") : null,
        'careers':
            careers != null && careers.isNotEmpty ? careers.join(",") : null,
        'companies': companies != null && companies.isNotEmpty
            ? companies.join(",")
            : null,
      });

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((mentor) => Mentor.fromJson(mentor)).toList();
      } else {
        throw Exception("멘토 검색 실패");
      }
    } catch (e) {
      Logger().e("❌ 멘토 검색 실패: $e");
      return [];
    }
  }

  /// **📌 멘토 검색 및 필터링**
  // Future<List<MentorModel>> searchMentors({
  //   String? query,
  //   String? job,
  //   String? career,
  //   String? company,
  // }) async {
  //   try {
  //     final response = await apiClient.get('/search', queryParams: {
  //       'query': query,
  //       'job': job,
  //       'career': career,
  //       'company': company,
  //     });

  //     if (response.statusCode == 200) {
  //       List<dynamic> data = response.data;
  //       return data.map((mentor) => MentorModel.fromJson(mentor)).toList();
  //     } else {
  //       throw Exception("멘토 검색 실패");
  //     }
  //   } catch (e) {
  //     Logger().e("❌ 멘토 검색 실패: $e");
  //     return [];
  //   }
  // }

  /// **📌 직무 리스트 조회**
  Future<List<String>> getJobList() async {
    try {
      final response = await apiClient.get('/search/jobs');

      if (response.statusCode == 200) {
        return List<String>.from(response.data.map((job) => job['name']));
      } else {
        throw Exception("직무 리스트 조회 실패");
      }
    } catch (e) {
      Logger().e("❌ 직무 리스트 조회 실패: $e");
      return [];
    }
  }

  /// **📌 연차 리스트 조회**
  Future<List<String>> getCareerList() async {
    try {
      final response = await apiClient.get('/search/careers');

      if (response.statusCode == 200) {
        return List<String>.from(
            response.data.map((career) => career['years']));
      } else {
        throw Exception("연차 리스트 조회 실패");
      }
    } catch (e) {
      Logger().e("❌ 연차 리스트 조회 실패: $e");
      return [];
    }
  }

  /// **📌 회사 리스트 조회**
  Future<List<String>> getCompanyList() async {
    try {
      final response = await apiClient.get('/search/companies');

      if (response.statusCode == 200) {
        return List<String>.from(
            response.data.map((company) => company['name']));
      } else {
        throw Exception("회사 리스트 조회 실패");
      }
    } catch (e) {
      Logger().e("❌ 회사 리스트 조회 실패: $e");
      return [];
    }
  }

  /// **📌 전체 멘토 가져오기**
  Future<List<Mentor>> getAllMentors() async {
    final response = await apiClient.get('/mentors/all');
    return (response.data as List)
        .map((json) => Mentor.fromJson(json))
        .toList();
  }
}
