// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert/expert_repository.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert/expert_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert_service.dart';
// import 'package:lms_app/_providers/user_providers.dart';
// import 'package:logger/logger.dart';

// /// **📌 ExpertService Provider**
// final expertServiceProvider = Provider<ExpertService>((ref) {
//   final expertRepository = ExpertRepository(apiClient: ApiClient());
//   return ExpertService(expertRepository: expertRepository);
// });

// /// **📌 ExpertController Provider**
// final expertControllerProvider =
//     StateNotifierProvider<ExpertController, AsyncValue<List<ExpertModel>>>(
//         (ref) {
//   final expertService = ref.watch(expertServiceProvider);
//   return ExpertController(expertService);
// });

// /// **📌 개별 전문가 프로필 Provider**
// final expertProfileProvider =
//     FutureProvider.family<ExpertModel?, String>((ref, expertId) async {
//   final expertService = ref.watch(expertServiceProvider);
//   return await expertService.getExpertProfile(expertId);
// });

// /// **📌 전문가 등록 컨트롤러**
// class ExpertController extends StateNotifier<AsyncValue<List<ExpertModel>>> {
//   final ExpertService expertService;

//   ExpertController(this.expertService) : super(const AsyncValue.loading()) {
//     fetchExperts();
//   }

//   /// **✅ 전문가 등록**
//   Future<void> registerExpert({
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
//       final success = await expertService.registerExpert(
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
//         await fetchExperts(); // 등록 후 목록 갱신
//       } else {
//         Logger().e("❌ 전문가 등록 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 전문가 등록 중 오류 발생: $e");
//     }
//   }

//   /// **📌 전문가 목록 가져오기**
//   Future<void> fetchExperts() async {
//     state = const AsyncValue.loading();
//     try {
//       final experts = await expertService.getExperts();
//       state = AsyncValue.data(experts);
//       Logger().i("✅ 전문가 목록 가져오기 성공 (${experts.length}명)");
//     } catch (e) {
//       Logger().e("❌ 전문가 목록 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 전문가 프로필 가져오기**
//   Future<void> getExpertProfile(String expertId) async {
//     state = const AsyncValue.loading();
//     try {
//       final expert = await expertService.getExpertProfile(expertId);
//       state = AsyncValue.data(expert);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
// }

// // /// **📌 ExpertService Provider**
// // final expertServiceProvider = Provider<ExpertService>((ref) {
// //   final expertRepository = ExpertRepository(
// //     apiClient: ApiClient(),
// //   );
// //   return ExpertService(
// //     expertRepository: expertRepository,
// //   );
// // });

// // /// **📌 ExpertController Provider**
// // final expertControllerProvider =
// //     StateNotifierProvider<ExpertController, AsyncValue<List<ExpertModel>>>(
// //         (ref) {
// //   final expertService = ref.watch(expertServiceProvider);
// //   return ExpertController(expertService);
// // });

// // /// **📌 ExpertService Provider**
// // // final expertServiceProvider = Provider<ExpertService>((ref) {
// // //   final expertRepository = ExpertRepository(
// // //     apiClient: ApiClient(), // ✅ Corrected
// // //   );
// // //   return ExpertService(
// // //     expertRepository: expertRepository,
// // //   );
// // // });

// // // // final expertServiceProvider = Provider<ExpertService>((ref) {
// // // //   return ExpertService(
// // // //     expertRepository: ExpertRepository(
// // // //       apiClient: ref.read(apiClientProvider),
// // // //     ),
// // // //   );
// // // // });

// // // /// **📌 ExpertController Provider**
// // // final expertControllerProvider =
// // //     StateNotifierProvider<ExpertController, AsyncValue<bool>>((ref) {
// // //   final expertService = ref.watch(expertServiceProvider);
// // //   return ExpertController(expertService);
// // // });

// // /// **📌 전문가 등록 컨트롤러**
// // class ExpertController extends StateNotifier<AsyncValue<List<ExpertModel>>> {
// //   final ExpertService expertService;

// //   ExpertController(this.expertService) : super(const AsyncValue.loading()) {
// //     fetchExperts();
// //   }

// //   /// **✅ 전문가 등록**
// //   Future<void> registerExpert({
// //     required String userId,
// //     required String company,
// //     required String jobTitle,
// //     required int experience,
// //     String? education,
// //     List<String>? awards,
// //     List<String>? activities,
// //     List<String>? benefits,
// //   }) async {
// //     state = const AsyncValue.loading();
// //     try {
// //       final success = await expertService.registerExpert(
// //         userId: userId,
// //         company: company,
// //         jobTitle: jobTitle,
// //         experience: experience,
// //         education: education,
// //         awards: awards,
// //         activities: activities,
// //         benefits: benefits,
// //       );

// //       if (success) {
// //         Logger().i("✅ 전문가 등록 성공");
// //         // state = const AsyncValue.data(true);
// //         fetchExperts(); // 등록 후 목록 갱신
// //       } else {
// //         throw Exception("전문가 등록 실패");
// //       }
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }

// //   /// **📌 전문가 목록 가져오기**
// //   Future<void> fetchExperts() async {
// //     state = const AsyncValue.loading();
// //     try {
// //       final experts = await expertService.getExperts();
// //       state = AsyncValue.data(experts);
// //       Logger().i("✅ 전문가 목록 가져오기 성공");
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }
// // }
