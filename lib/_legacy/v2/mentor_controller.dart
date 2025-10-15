// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/career.dart';
// import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_chukchuk/supabase/model/review.dart';
// import 'package:logger/logger.dart';

// /// **📌 현재 로그인한 유저의 멘토 계정 목록 Provider**
// final currentMentorsProvider = Provider<List<MentorModel>>((ref) {
//   final mentorState = ref.watch(mentorControllerProvider);

//   return mentorState.when(
//     data: (mentors) => mentors, // ✅ 데이터가 있을 경우 반환
//     loading: () => [], // ✅ 로딩 중에는 빈 리스트 반환
//     error: (_, __) => [], // ✅ 에러 발생 시 빈 리스트 반환
//   );
// });

// // final currentMentorsProvider = FutureProvider<List<MentorModel>>((ref) async {
// //   final user = ref.watch(currentUserProvider);
// //   if (user == null) {
// //     return []; // 로그인하지 않은 경우 빈 리스트 반환
// //   }

// //   final mentorController = ref.watch(mentorControllerProvider.notifier);
// //   return await mentorController.fetchMentorsByUserId(user.id);
// // });

// /// **📌 ExpertService Provider**
// final mentorServiceProvider = Provider<MentorService>((ref) {
//   final mentorRepository = MentorRepository(apiClient: ApiClient());
//   return MentorService(mentorRepository: mentorRepository);
// });

// /// **📌 ExpertController Provider**
// final mentorControllerProvider =
//     StateNotifierProvider<MentorController, AsyncValue<List<MentorModel>>>(
//         (ref) {
//   final mentorService = ref.watch(mentorServiceProvider);
//   return MentorController(mentorService);
// });

// /// **📌 멘토 커리어 목록 Provider**
// final mentorCareersProvider =
//     FutureProvider.family<List<MentorCareerModel>, String>(
//         (ref, mentorId) async {
//   final mentorService = ref.watch(mentorServiceProvider);
//   return await mentorService.getMentorCareers(mentorId);
// });

// /// **📌 특정 멘토의 리뷰 목록 Provider**
// // final mentorReviewsProvider =
// //     FutureProvider.family<List<ReviewModel>, String>((ref, mentorId) async {
// //   final mentorService = ref.watch(mentorServiceProvider);
// //   return await mentorService.getMentorReviews(mentorId);
// // });

// /// **📌 개별 전문가 프로필 Provider**
// final mentorProfileProvider =
//     FutureProvider.family<MentorModel?, String>((ref, mentorId) async {
//   final mentorService = ref.watch(mentorServiceProvider);
//   return await mentorService.getMentorProfile(mentorId);
// });

// /// **📌 전문가 등록 컨트롤러**
// class MentorController extends StateNotifier<AsyncValue<List<MentorModel>>> {
//   final MentorService mentorService;

//   MentorController(this.mentorService) : super(const AsyncValue.loading()) {
//     fetchMentors();
//   }

//   /// **✅ 전문가 등록**
//   Future<void> registerMentor({
//     required String userId,
//     required String company,
//     required String jobTitle,
//     required int experience,
//     String? education,
//     List<String>? awards,
//     List<String>? activities,
//     List<String>? benefits,
//   }) async {
//     try {
//       final success = await mentorService.registerMentor(
//         userId: userId,
//         company: company,
//         jobTitle: jobTitle,
//         experience: experience,
//         education: education,
//         awards: awards,
//         activities: activities,
//         benefits: benefits,
//       );

//       if (success) {
//         Logger().i("✅ 전문가 등록 성공");
//         await fetchMentors(); // 등록 후 목록 갱신
//       } else {
//         Logger().e("❌ 전문가 등록 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 전문가 등록 중 오류 발생: $e");
//     }
//   }

//   /// ✅ **선택한 경력을 mentors_career 테이블에 등록**
//   Future<void> submitMentorCareers({
//     required String mentorId,
//     required List<Map<String, dynamic>> selectedCareers,
//   }) async {
//     try {
//       List<Map<String, dynamic>> formattedCareers =
//           selectedCareers.map((career) {
//         return {
//           "mentor_id": career["id"],
//           "company": career["company"],
//           "job_title": career["position"], // `position`을 `job_title`로 매핑
//           "start_date":
//               career.containsKey("start_date") && career["start_date"] != null
//                   ? career["start_date"]
//                   : DateFormat("yyyy-MM-dd").format(DateTime.now()), // 기본값 설정
//           "end_date":
//               career.containsKey("end_date") && career["end_date"] != null
//                   ? career["end_date"]
//                   : DateFormat("yyyy-MM-dd").format(DateTime.now()), // 기본값 설정
//           "experience": career.containsKey("years")
//               ? int.tryParse(
//                       career["years"].replaceAll(RegExp(r'[^0-9]'), '')) ??
//                   0
//               : 0,
//           "verification_status": "pending",
//           "verification_proof": null,
//           "created_at":
//               DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()),
//         };
//       }).toList();

//       final success = await mentorService.registerMentorCareer(
//         userId: mentorId,
//         careers: formattedCareers,
//       );

//       if (success) {
//         Logger().i("✅ 멘토 경력 등록 성공: ${formattedCareers.length}건");
//       } else {
//         Logger().e("❌ 멘토 경력 등록 실패");
//       }
//     } catch (e) {
//       Logger().e("⛔ 멘토 경력 등록 중 오류 발생: $e");
//     }
//   }

//   /// **📌 전문가 목록 가져오기**
//   Future<void> fetchMentors() async {
//     state = const AsyncValue.loading();
//     try {
//       final mentors = await mentorService.getMentors();
//       state = AsyncValue.data(mentors);
//       Logger().i("✅ 전문가 목록 가져오기 성공 (${mentors.length}명)");
//     } catch (e) {
//       Logger().e("❌ 전문가 목록 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   Future<MentorModel?> fetchMentorProfile(String mentorId) async {
//     state = const AsyncValue.loading();
//     try {
//       final mentor = await mentorService.getMentorProfile(mentorId);
//       if (mentor == null) return null;
//       state = AsyncValue.data([mentor]);
//       Logger().i("✅ 전문가 프로필 가져오기 성공 (${mentor?.name}님)");
//     } catch (e) {
//       Logger().e("❌ 전문가 목록 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//     return null;
//   }

//   Future<List<MentorModel>> fetchMentorsByUserId(String userId) async {
//     state = const AsyncValue.loading();
//     try {
//       final mentors = await mentorService.getMentorsByUserId(userId);
//       state = AsyncValue.data(mentors);
//       Logger().i("✅ 전문가 목록 가져오기 성공 (${mentors.length}명)");
//       return mentors;
//     } catch (e) {
//       Logger().e("❌ 전문가 목록 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//       return [];
//     }
//   }

//   /// **✅ 전문가 프로필 가져오기**
//   Future<void> getExpertProfile(String mentorId) async {
//     state = const AsyncValue.loading();
//     try {
//       final mentor = await mentorService.getMentorProfile(mentorId);
//       if (mentor == null) return;
//       state = AsyncValue.data([mentor]);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// ✅ **멘토 프로필 업데이트**
//   Future<bool> updateMentorProfile(
//       String userId, Map<String, dynamic> updates) async {
//     try {
//       final success = await mentorService.updateMentorProfile(
//           userId: userId, updates: updates);
//       if (success) {
//         await fetchMentorProfile(userId); // 업데이트 후 다시 조회
//       }
//       return success; // ✅ Ensure a boolean is returned
//     } catch (e) {
//       Logger().e("❌ 멘토 프로필 업데이트 실패: $e");
//       return false; // ✅ Return false on failure
//     }
//   }

//   /// ✅ **닉네임 변경**
//   Future<bool> updateNickname(String userId, String newNickname) async {
//     try {
//       final success = await mentorService.updateUserNickname(
//           userId: userId, newNickname: newNickname);
//       if (success) {
//         await fetchMentorProfile(userId);
//       }
//       return success; // ✅ 성공 여부 반환
//     } catch (e) {
//       Logger().e("❌ 닉네임 변경 실패: $e");
//       return false; // ✅ 실패 시 false 반환
//     }
//   }

//   /// ✅ **멘토의 모든 커리어 가져오기**
//   Future<List<MentorCareerModel>> fetchMentorCareers(String mentorId) async {
//     try {
//       final careers = await mentorService.getMentorCareers(mentorId);
//       Logger().i("✅ 멘토 커리어 가져오기 성공 (${careers.length}건)");
//       return careers;
//     } catch (e) {
//       Logger().e("❌ 멘토 커리어 가져오기 실패: $e");
//       return [];
//     }
//   }
// }
