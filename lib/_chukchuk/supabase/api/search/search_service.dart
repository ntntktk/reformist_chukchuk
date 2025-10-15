import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/search/search_repository.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';

class SearchService {
  final SearchRepository searchRepository;

  SearchService({required this.searchRepository});

  /// **📌 멘토 검색 및 필터링 (다중 선택 지원)**
  Future<List<Mentor>> searchMentors({
    String? query,
    Set<String>? jobs,
    Set<String>? careers,
    Set<String>? companies,
  }) async {
    return await searchRepository.searchMentors(
      query: query,
      jobs: jobs,
      careers: careers,
      companies: companies,
    );
  }

  /// **📌 멘토 검색 및 필터링**
  // Future<List<MentorModel>> searchMentors({
  //   String? query,
  //   String? job,
  //   String? career,
  //   String? company,
  // }) async {
  //   return await searchRepository.searchMentors(
  //     query: query,
  //     job: job,
  //     career: career,
  //     company: company,
  //   );
  // }

  /// **📌 직무 리스트 조회**
  Future<List<String>> getJobList() async {
    return await searchRepository.getJobList();
  }

  /// **📌 연차 리스트 조회**
  Future<List<String>> getCareerList() async {
    return await searchRepository.getCareerList();
  }

  /// **📌 회사 리스트 조회**
  Future<List<String>> getCompanyList() async {
    return await searchRepository.getCompanyList();
  }

  /// **📌 전체 멘토 가져오기**
  Future<List<Mentor>> fetchAllMentors() async {
    return await searchRepository.getAllMentors();
  }
}
