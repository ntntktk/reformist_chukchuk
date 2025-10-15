// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/api/home/HomeRepository.dart';
// import 'package:lms_app/_chukchuk/supabase/api/home/HomeService.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/home_repository.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/home_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// import 'package:logger/logger.dart';

// /// **📌 검색 필터 상태 Provider**
// final searchFiltersProvider = StateProvider<Map<String, String>>((ref) => {
//       "직무": "",
//       "커리어": "",
//       "회사": "",
//     });

// /// **📌 홈 컨트롤러 Provider**
// final homeControllerProvider =
//     StateNotifierProvider<CCHomeController, AsyncValue<HomeState>>((ref) {
//   final apiClient = ApiClient();
//   final homeRepository = CCHomeRepository(apiClient);
//   final homeService = CCHomeService(homeRepository);
//   return CCHomeController(homeService);
// });

// /// **📌 홈 상태 모델**
// class HomeState {
//   final List<MentorModel> recommendedMentors;
//   final List<MentorModel> popularMentors;
//   final List<ReviewModel> latestReviews;
//   final List<MentorModel> allMentors;
//   final List<MentorModel> filteredMentors; // ✅ 추가
//   final List<MentorModel> matchedMentors; // ✅ 추가

//   HomeState({
//     required this.recommendedMentors,
//     required this.popularMentors,
//     required this.latestReviews,
//     required this.allMentors,
//     required this.filteredMentors, // ✅ 추가
//     required this.matchedMentors, // ✅ 추가
//   });

//   HomeState.initial()
//       : recommendedMentors = [],
//         popularMentors = [],
//         latestReviews = [],
//         allMentors = [],
//         matchedMentors = [], // ✅ 추가
//         filteredMentors = []; // ✅ 추가
// }

// /// **📌 홈 컨트롤러**
// class CCHomeController extends StateNotifier<AsyncValue<HomeState>> {
//   final CCHomeService homeService;
//   List<MentorModel> allMentors = []; // 전체 멘토 데이터 저장
//   // List<MentorModel> _allMentors = []; // 전체 멘토 데이터 저장

//   CCHomeController(this.homeService) : super(const AsyncValue.loading()) {
//     fetchHomeData();
//   }

//   /// **📌 홈 화면 데이터 불러오기**
//   Future<void> fetchHomeData({String? menteeId}) async {
//     state = const AsyncValue.loading();
//     try {
//       final recommendedMentors = await homeService.fetchRecommendedMentors();
//       final popularMentors = await homeService.fetchPopularMentors();
//       final matchedMentors =
//           await homeService.fetchMatchedMentors(menteeId ?? '');
//       final filteredMentors = await homeService.fetchAllMentors();
//       // final latestReviews = await homeService.fetchLatestReviews();
//       Logger().i(
//           "✅ 홈 데이터 로딩 성공 - 추천 멘토: ${recommendedMentors.length}, 인기 멘토: ${popularMentors.length}");

//       state = AsyncValue.data(
//         HomeState(
//             allMentors: allMentors,
//             filteredMentors: filteredMentors,
//             // allMentors, // ✅ 초기 필터링 리스트는 전체 멘토 리스트
//             recommendedMentors: recommendedMentors,
//             popularMentors: popularMentors,
//             matchedMentors: matchedMentors,
//             latestReviews: []
//             // latestReviews,
//             ),
//       );
//     } catch (e, stackTrace) {
//       state = AsyncValue.error(e, stackTrace);
//       Logger().e("❌ 홈 데이터 로딩 실패: $e");
//     }
//   }

//   /// **📌 전체 멘토 데이터 가져오기**
//   Future<void> fetchMentors() async {
//     state = const AsyncValue.loading();
//     try {
//       final mentors = await homeService.fetchAllMentors();
//       allMentors = mentors;
//       // _allMentors = mentors;

//       // ✅ Wrap mentors inside HomeState
//       state = AsyncValue.data(HomeState(
//         allMentors: mentors,
//         recommendedMentors: mentors, // Set mentors here
//         filteredMentors: mentors, // ✅ 초기화 시 필터링 리스트도 전체 멘토로 설정
//         matchedMentors: mentors, // ✅ 초기화 시 필터링 리스트도 전체 멘토로 설정
//         popularMentors: [], // Default empty list (or fetch separately)
//         latestReviews: [], // Default empty list
//       ));
//     } catch (e, stackTrace) {
//       state = AsyncValue.error(e, stackTrace);
//       Logger().e("❌ 멘토 데이터 로딩 실패: $e");
//     }
//   }

//   /// **📌 필터링 및 검색 적용**
//   Future<void> applyFiltersAndSearch(Map<String, String> filters) async {
//     state = const AsyncValue.loading();
//     try {
//       final query = filters["query"] ?? "";
//       final company = filters["회사"] ?? "";
//       final jobTitle = filters["직무"] ?? "";
//       final experience = filters["커리어"] ?? "";

//       List<MentorModel> mentors;

//       if (query.isNotEmpty) {
//         // 🔍 검색어가 존재하면 검색 API 호출
//         mentors = await homeService.searchMentors(query);
//         Logger().i("🔍 검색 결과: ${mentors.length}");
//       } else if (company.isNotEmpty ||
//           jobTitle.isNotEmpty ||
//           experience.isNotEmpty) {
//         // 🎯 필터링 API 호출
//         mentors = await homeService.filterMentors(
//           company: company,
//           jobTitle: jobTitle,
//           experience: experience.isNotEmpty ? int.tryParse(experience) : null,
//         );
//       } else {
//         // 🔄 필터가 없으면 전체 목록 다시 불러오기
//         mentors =
//             state.value?.allMentors ?? await homeService.fetchAllMentors();
//       }

//       Logger().i("🔍 필터/검색 후 멘토 개수: ${mentors.length}");

//       state = AsyncValue.data(HomeState(
//         filteredMentors: mentors, // 🔍 필터링된 멘토 리스트 업데이트

//         recommendedMentors: mentors, // TODO: CC - 추천 멘토, 인기 멘토, 리뷰 리스트 유지
//         // state.value?.recommendedMentors ?? [], // ✅ 기존 추천 멘토 유지
//         popularMentors: state.value?.popularMentors ?? [], // ✅ 기존 인기 멘토 유지
//         matchedMentors: state.value?.matchedMentors ?? [], // ✅ 기존 매칭 멘토 유지
//         latestReviews: state.value?.latestReviews ?? [], // ✅ 기존 리뷰 유지
//         allMentors: state.value?.allMentors ?? [], // ✅ 전체 멘토 유지
//       ));
//     } catch (e, stackTrace) {
//       state = AsyncValue.error(e, stackTrace);
//       Logger().e("❌ 멘토 검색/필터링 실패: $e");
//     }
//   }

//   /// **📌 필터 초기화 기능**
//   void resetFilters() {
//     state = AsyncValue.data(HomeState(
//       allMentors: allMentors,
//       filteredMentors: allMentors, // ✅ 전체 멘토 리스트 복구
//       recommendedMentors: state.value?.recommendedMentors ?? [],
//       popularMentors: state.value?.popularMentors ?? [],
//       matchedMentors: state.value?.matchedMentors ?? [],
//       latestReviews: state.value?.latestReviews ?? [],
//     ));
//   }
// }
