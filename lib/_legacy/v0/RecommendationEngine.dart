// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:convert';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';

// class RecommendationEngine {
//   final UserActivity userActivity;

//   RecommendationEngine({required this.userActivity});

//   /// **📌 3번 이상 조회한 카테고리 기반 추천**
//   List<ExpertModel> getFrequentCategoryExperts(List<ExpertModel> allExperts) {
//     List<String> frequentCategories = userActivity.categoryClickCount.entries
//         .where((entry) => entry.value >= 3)
//         .map((entry) => entry.key)
//         .toList();

//     return allExperts
//         .where((expert) => frequentCategories.contains(expert.jobTitle))
//         .toList();
//   }

//   /// **📌 선호 평점 범위 내 추천**
//   List<ExpertModel> getPreferredRatingExperts(List<ExpertModel> allExperts) {
//     if (userActivity.preferredRating == 0.0) return allExperts;
//     double minRating = userActivity.preferredRating - 0.5;
//     double maxRating = userActivity.preferredRating + 0.5;

//     return allExperts
//         .where((expert) =>
//             expert.rating! >= minRating && expert.rating! <= maxRating)
//         .toList();
//   }

//   /// **📌 연관 키워드 기반 추천 (검색어 매칭)**
//   List<ExpertModel> getKeywordMatchedExperts(List<ExpertModel> allExperts) {
//     return allExperts
//         .where((expert) => userActivity.recentSearches.any((keyword) =>
//             expert.jobTitle.toLowerCase().contains(keyword.toLowerCase()) ||
//             expert.name.toLowerCase().contains(keyword.toLowerCase())))
//         .toList();
//   }

//   /// **📌 추천의 이유 반환**
//   String getRecommendationReason() {
//     if (userActivity.categoryClickCount.isEmpty) {
//       return "최근 검색 내역을 기반으로 전문가를 추천합니다.";
//     }

//     var sortedCategories = userActivity.categoryClickCount.entries.toList()
//       ..sort((a, b) => b.value.compareTo(a.value));

//     return "최근 '${sortedCategories.first.key}' 카테고리를 많이 찾으셨군요!";
//   }

//   /// **📌 추천된 전문가가 어떤 기준으로 추천되었는지 태그 추가**
//   String getExpertRecommendationTag(ExpertModel expert) {
//     if (userActivity.categoryClickCount.containsKey(expert.jobTitle)) {
//       return "카테고리 기반 추천";
//     }
//     if (expert.rating! >= userActivity.preferredRating - 0.5 &&
//         expert.rating! <= userActivity.preferredRating + 0.5) {
//       return "선호 평점과 일치";
//     }
//     return "연관 검색어 기반 추천";
//   }

//   /// **📌 최종 추천 리스트 (모든 알고리즘 결합)**
//   List<ExpertModel> getFinalRecommendations(List<ExpertModel> allExperts) {
//     Set<ExpertModel> recommendations = {};

//     recommendations.addAll(getFrequentCategoryExperts(allExperts));
//     recommendations.addAll(getPreferredRatingExperts(allExperts));
//     recommendations.addAll(getKeywordMatchedExperts(allExperts));

//     return recommendations.toList().take(5).toList(); // 중복 제거 후 5개 추천
//   }
// }

// // class RecommendationEngine {
// //   final UserActivity userActivity;

// //   RecommendationEngine({required this.userActivity});

// //   /// **3번 이상 조회한 카테고리 기반 추천**
// //   List<Map<String, dynamic>> getFrequentCategoryExperts(
// //       List<Map<String, dynamic>> allExperts) {
// //     List<String> frequentCategories = userActivity.categoryClickCount.entries
// //         .where((entry) => entry.value >= 3)
// //         .map((entry) => entry.key)
// //         .toList();

// //     return allExperts
// //         .where((expert) => frequentCategories.contains(expert["category"]))
// //         .toList();
// //   }

// //   /// **추천의 이유를 반환**
// //   String getRecommendationReason() {
// //     if (userActivity.categoryClickCount.isEmpty) {
// //       return "최근 검색 내역을 기반으로 전문가를 추천합니다.";
// //     }

// //     var sortedCategories = userActivity.categoryClickCount.entries.toList()
// //       ..sort((a, b) => b.value.compareTo(a.value));

// //     return "최근 '${sortedCategories.first.key}' 카테고리를 많이 찾으셨군요!";
// //   }

// //   /// **추천된 전문가가 어떤 기준으로 추천되었는지 태그 추가**
// //   String getExpertRecommendationTag(Map<String, dynamic> expert) {
// //     if (userActivity.categoryClickCount.containsKey(expert["category"])) {
// //       return "카테고리 기반 추천";
// //     }
// //     if (expert["rating"] >= userActivity.preferredRating - 0.5 &&
// //         expert["rating"] <= userActivity.preferredRating + 0.5) {
// //       return "선호 평점과 일치";
// //     }
// //     return "연관 검색어 기반 추천";
// //   }

// //   /// **선호 평점 범위 내 추천**
// //   List<Map<String, dynamic>> getPreferredRatingExperts(
// //       List<Map<String, dynamic>> allExperts) {
// //     if (userActivity.preferredRating == 0.0) return allExperts;
// //     double minRating = userActivity.preferredRating - 0.5;
// //     double maxRating = userActivity.preferredRating + 0.5;

// //     return allExperts
// //         .where((expert) =>
// //             expert["rating"] >= minRating && expert["rating"] <= maxRating)
// //         .toList();
// //   }

// //   /// **연관 키워드 기반 추천 (검색어 매칭)**
// //   List<Map<String, dynamic>> getKeywordMatchedExperts(
// //       List<Map<String, dynamic>> allExperts) {
// //     List<Map<String, dynamic>> recommended = [];
// //     for (String keyword in userActivity.recentSearches) {
// //       recommended.addAll(allExperts
// //           .where((expert) => expert["category"].contains(keyword))
// //           .toList());
// //     }

// //     return recommended.toSet().toList().take(5).toList();
// //   }

// //   /// **최종 추천 리스트 (모든 알고리즘 결합)**
// //   List<Map<String, dynamic>> getFinalRecommendations(
// //       List<Map<String, dynamic>> allExperts) {
// //     List<Map<String, dynamic>> recommendations = [];

// //     recommendations.addAll(getFrequentCategoryExperts(allExperts));
// //     recommendations.addAll(getPreferredRatingExperts(allExperts));
// //     recommendations.addAll(getKeywordMatchedExperts(allExperts));

// //     return recommendations.toSet().toList().take(5).toList(); // 중복 제거 후 5개만 추천
// //   }
// // }

// // class RecommendationEngine {
// //   final UserActivity userActivity;

// //   RecommendationEngine({required this.userActivity});

// //   /// **최근 검색어와 관련된 전문가 추천**
// //   List<Map<String, dynamic>> getRecommendedExperts(
// //       List<Map<String, dynamic>> allExperts) {
// //     List<Map<String, dynamic>> recommended = [];

// //     for (String keyword in userActivity.recentSearches) {
// //       recommended.addAll(allExperts
// //           .where((expert) => expert["category"].contains(keyword))
// //           .toList());
// //     }

// //     // 중복 제거 후 상위 5개만 추천
// //     return recommended.toSet().toList().take(5).toList();
// //   }

// //   /// **사용자가 클릭한 전문가와 유사한 전문가 추천**
// //   List<Map<String, dynamic>> getSimilarExperts(
// //       List<Map<String, dynamic>> allExperts) {
// //     if (userActivity.clickedExperts.isEmpty) return [];

// //     List<String> clickedCategories = userActivity.clickedExperts
// //         .map((e) => e["category"])
// //         .toList() as List<String>;
// //     List<Map<String, dynamic>> recommended = [];

// //     for (String category in clickedCategories) {
// //       recommended.addAll(allExperts
// //           .where((expert) => expert["category"] == category)
// //           .toList());
// //     }

// //     // 중복 제거 후 상위 5개만 추천
// //     return recommended.toSet().toList().take(5).toList();
// //   }
// // }

// class UserActivity {
//   List<String> recentSearches = [];
//   List<Map<String, dynamic>> clickedExperts = [];
//   Map<String, int> categoryClickCount = {}; // 카테고리 클릭 빈도
//   double preferredRating = 0.0; // 선호하는 평균 평점

//   /// **사용자 활동을 저장**
//   Future<void> saveActivity() async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString("recentSearches", jsonEncode(recentSearches));
//     prefs.setString("clickedExperts", jsonEncode(clickedExperts));
//     prefs.setString("categoryClickCount", jsonEncode(categoryClickCount));
//     prefs.setDouble("preferredRating", preferredRating);
//   }

//   /// **로컬 저장소에서 사용자 활동 로드**
//   Future<void> loadActivity() async {
//     final prefs = await SharedPreferences.getInstance();
//     recentSearches =
//         jsonDecode(prefs.getString("recentSearches") ?? "[]").cast<String>();
//     clickedExperts = List<Map<String, dynamic>>.from(
//         jsonDecode(prefs.getString("clickedExperts") ?? "[]"));
//     categoryClickCount = Map<String, int>.from(
//         jsonDecode(prefs.getString("categoryClickCount") ?? "{}"));
//     preferredRating = prefs.getDouble("preferredRating") ?? 0.0;
//   }

//   /// **최근 검색어 추가**
//   void addSearch(String keyword) {
//     if (!recentSearches.contains(keyword)) {
//       recentSearches.insert(0, keyword);
//       if (recentSearches.length > 5) recentSearches.removeLast();
//     }
//     saveActivity();
//   }

//   /// **전문가 클릭 기록 추가 + 카테고리 클릭 카운트 증가**
//   void addClickedExpert(Map<String, dynamic> expert) {
//     clickedExperts.insert(0, expert);
//     if (clickedExperts.length > 5) clickedExperts.removeLast();

//     // 클릭한 전문가의 카테고리 저장
//     String category = expert["category"];
//     categoryClickCount[category] = (categoryClickCount[category] ?? 0) + 1;

//     // 선호하는 평균 평점 계산
//     double totalRating =
//         clickedExperts.fold(0, (sum, expert) => sum + expert["rating"]);
//     preferredRating = totalRating / clickedExperts.length;

//     saveActivity();
//   }
// }

// // class UserActivity {
// //   List<String> recentSearches = [];
// //   List<Map<String, dynamic>> clickedExperts = [];
// //   List<Map<String, dynamic>> recentRequests = [];

// //   /// **사용자 활동을 로컬 저장소에 저장**
// //   Future<void> saveActivity() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     prefs.setString("recentSearches", jsonEncode(recentSearches));
// //     prefs.setString("clickedExperts", jsonEncode(clickedExperts));
// //     prefs.setString("recentRequests", jsonEncode(recentRequests));
// //   }

// //   /// **로컬 저장소에서 사용자 활동 로드**
// //   Future<void> loadActivity() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     recentSearches =
// //         jsonDecode(prefs.getString("recentSearches") ?? "[]").cast<String>();
// //     clickedExperts = List<Map<String, dynamic>>.from(
// //         jsonDecode(prefs.getString("clickedExperts") ?? "[]"));
// //     recentRequests = List<Map<String, dynamic>>.from(
// //         jsonDecode(prefs.getString("recentRequests") ?? "[]"));
// //   }

// //   /// **최근 검색어 추가**
// //   void addSearch(String keyword) {
// //     if (!recentSearches.contains(keyword)) {
// //       recentSearches.insert(0, keyword);
// //       if (recentSearches.length > 5) recentSearches.removeLast();
// //     }
// //     saveActivity();
// //   }

// //   /// **전문가 클릭 기록 추가**
// //   void addClickedExpert(Map<String, dynamic> expert) {
// //     clickedExperts.insert(0, expert);
// //     if (clickedExperts.length > 5) clickedExperts.removeLast();
// //     saveActivity();
// //   }

// //   /// **최근 요청 기록 추가**
// //   void addRecentRequest(Map<String, dynamic> request) {
// //     recentRequests.insert(0, request);
// //     if (recentRequests.length > 5) recentRequests.removeLast();
// //     saveActivity();
// //   }
// // }
