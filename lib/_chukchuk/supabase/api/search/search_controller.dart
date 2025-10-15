import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:lms_app/_chukchuk/supabase/api/search/search_repository.dart';
import 'package:lms_app/_chukchuk/supabase/api/search/search_service.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:logger/logger.dart';

/// **📌 Search Service Provider**
final searchServiceProvider = Provider<SearchService>((ref) {
  final searchRepository = SearchRepository(apiClient: ApiClient());
  return SearchService(searchRepository: searchRepository);
});

/// **📌 Search Controller Provider**
final searchControllerProvider =
    StateNotifierProvider<SearchController, AsyncValue<List<Mentor>>>((ref) {
  final searchService = ref.watch(searchServiceProvider);
  return SearchController(searchService);
});

/// **📌 탐색 컨트롤러**
class SearchController extends StateNotifier<AsyncValue<List<Mentor>>> {
  final SearchService searchService;

  SearchController(this.searchService) : super(const AsyncValue.loading());

  /// **📌 멘토 검색 및 필터링 (다중 선택 지원)**
  Future<void> searchMentors({
    String? query,
    Set<String>? jobs,
    Set<String>? careers,
    Set<String>? companies,
  }) async {
    state = const AsyncValue.loading();
    try {
      // ✅ 필터가 없으면 전체 멘토 불러오기
      if ((query == null || query.isEmpty) &&
          (jobs == null || jobs.isEmpty) &&
          (careers == null || careers.isEmpty) &&
          (companies == null || companies.isEmpty)) {
        Logger().i("🔍 필터 없음 → 전체 멘토 불러오기");
        state = const AsyncValue.loading();
        final allMentors = await searchService.fetchAllMentors(); // 전체 멘토 조회
        state = AsyncValue.data(allMentors);
        return;
      }

      // ✅ 필터가 있을 경우 검색 실행
      final mentors = await searchService.searchMentors(
        query: query,
        jobs: jobs,
        careers: careers,
        companies: companies,
      );

      state = AsyncValue.data(mentors);
      Logger().i("✅ 검색 결과: ${mentors.length}명");
    } catch (e) {
      Logger().e("❌ 검색 실패: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// **📌 멘토 검색 및 필터링**

  // Future<void> searchMentors({
  //   String? query,
  //   String? job,
  //   String? career,
  //   String? company,
  // }) async {
  //   state = const AsyncValue.loading();
  //   try {
  //     // ✅ 필터가 없으면 전체 멘토 불러오기
  //     if ((query == null || query.isEmpty) &&
  //         (job == null || job.isEmpty) &&
  //         (career == null || career.isEmpty) &&
  //         (company == null || company.isEmpty)) {
  //       Logger().i("🔍 필터 없음 → 전체 멘토 불러오기");
  //       state = const AsyncValue.loading();
  //       final allMentors = await searchService.fetchAllMentors(); // 전체 멘토 조회
  //       state = AsyncValue.data(allMentors);
  //       return;
  //     }

  //     // ✅ 필터가 있을 경우 검색 실행
  //     final mentors = await searchService.searchMentors(
  //       query: query,
  //       job: job,
  //       career: career,
  //       company: company,
  //     );

  //     state = AsyncValue.data(mentors);
  //     Logger().i("✅ 검색 결과: ${mentors.length}명");
  //   } catch (e) {
  //     Logger().e("❌ 검색 실패: $e");
  //     state = AsyncValue.error(e, StackTrace.current);
  //   }
  // }

  /// **📌 직무 리스트 가져오기**
  Future<List<String>> getJobList() async {
    return await searchService.getJobList();
  }

  /// **📌 연차 리스트 가져오기**
  Future<List<String>> getCareerList() async {
    return await searchService.getCareerList();
  }

  /// **📌 회사 리스트 가져오기**
  Future<List<String>> getCompanyList() async {
    return await searchService.getCompanyList();
  }
}
