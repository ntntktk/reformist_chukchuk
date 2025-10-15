// import 'package:flutter/widgets.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/fcm_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:lms_app/_legacy/v0/controllers/_providers/user_providers.dart';
// import 'package:logger/logger.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'auth_service.dart';
// // import '../models/user_model.dart';

// final currentUserProvider = Provider<UserModel?>((ref) {
//   final authState = ref.watch(authControllerProvider);
//   // 데이터 상태라면 user를 반환, loading/error인 경우에는 null 반환
//   return authState.when(
//     data: (user) => user,
//     loading: () => null,
//     error: (_, __) => null,
//   );
// });

// final fcmServiceProvider = Provider<FcmService>((ref) {
//   // final apiClient = ref.watch(apiClientProvider);
//   return FcmService(apiClient: ApiClient());
// });

// /// **📌 AuthController Provider**
// final authControllerProvider =
//     StateNotifierProvider<AuthController, AsyncValue<UserModel?>>((ref) {
//   final authService = ref.watch(authServiceProvider);
//   final fcmService = ref.watch(fcmServiceProvider); // ✅ FcmService 주입
//   Logger().i("🔥 AuthController 생성: $authService");
//   return AuthController(authService, fcmService);
// });

// /// **📌 AuthController (로그인/회원가입/프로필 관리)**
// class AuthController extends StateNotifier<AsyncValue<UserModel?>> {
//   final AuthService authService;
//   final FcmService fcmService;

//   AuthController(this.authService, this.fcmService)
//       : super(const AsyncValue.loading());

//   /// **📌 앱 실행 시 자동 로그인 정보 불러오기**
//   Future<void> loadUserData({required BuildContext context}) async {
//     try {
//       final user = await authService.fetchUserData(context: context);
//       state = AsyncValue.data(user);

//       // ✅ 필수 정보가 없으면 자동으로 프로필 정보 업데이트 요청
//       if (user?.fullName == null || user?.role == null) {
//         await fetchUserData();
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 회원가입**
//   Future<void> signUp(String email, String password) async {
//     state = const AsyncValue.loading();
//     try {
//       final user = await authService.signUp(email, password);
//       state = AsyncValue.data(user);
//       Logger().i("✅ 회원가입 성공: $user");
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 로그인 (토큰 저장)**
//   Future<void> signIn(String email, String password) async {
//     Logger().i("🔥 로그인 요청: $email");

//     state = const AsyncValue.loading();
//     try {
//       final user = await authService.signIn(email, password);

//       if (user != null) {
//         Logger().i("✅ 로그인 성공: ${user.toJson()}");

//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('access_token', user.accessToken ?? "");
//         await prefs.setString('refresh_token', user.refreshToken ?? "");

//         state = AsyncValue.data(user);
//       } else {
//         state = AsyncValue.error("로그인 실패", StackTrace.current);
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **📌 로그아웃**
//   Future<void> signOut() async {
//     state = const AsyncValue.loading();
//     try {
//       await authService.signOut();
//       state = const AsyncValue.data(null); // ✅ 로그아웃 후 상태 초기화
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 유저 프로필 업데이트**
//   Future<bool> updateUserProfile({
//     required String userId,
//     String? fullName,
//     String? avatarUrl,
//     String? role,
//   }) async {
//     state = const AsyncValue.loading();
//     try {
//       final response = await authService.updateUserProfile(
//         userId: userId,
//         fullName: fullName,
//         avatarUrl: avatarUrl,
//         role: role,
//       );

//       if (response) {
//         Logger().i("✅ 프로필 업데이트 성공: $fullName, $avatarUrl, $role");

//         // 유저 정보 다시 불러오기
//         final updatedUser = await authService.getUserProfile(userId);
//         state = AsyncValue.data(updatedUser);
//         return true;
//       } else {
//         throw Exception("프로필 업데이트 실패");
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//     return false;
//   }

//   /// **✅ 유저 프로필 업데이트 (추가 정보 업데이트)**
//   /// **✅ 유저 프로필 추가 정보 업데이트**
//   Future<UserModel?> updateProfileDetails({
//     required String userId,
//     String? currentJob,
//     String? company,
//     int? experienceYears,
//     List<String>? pastCompanies,
//     List<String>? interestJobs,
//     List<String>? interestCompanies,
//     List<String>? networkingPreferences,
//   }) async {
//     state = const AsyncValue.loading();
//     try {
//       final updatedUser = await authService.updateProfileDetails(
//         userId: userId,
//         currentJob: currentJob,
//         company: company,
//         experienceYears: experienceYears,
//         pastCompanies: pastCompanies,
//         interestJobs: interestJobs,
//         interestCompanies: interestCompanies,
//         networkingPreferences: networkingPreferences,
//       );
//       if (updatedUser != null) {
//         Logger().i("✅ 프로필 업데이트 성공: ${updatedUser.toJson()}");
//         state = AsyncValue.data(updatedUser);
//         return updatedUser;
//       } else {
//         throw Exception("프로필 업데이트 실패");
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//     return null;
//   }

//   /// ✅ **FCM 토큰 업데이트**
//   Future<void> updateFcmToken(String userId, String fcmToken) async {
//     Logger().i("🔄 FCM 토큰 업데이트: userId=$userId, fcmToken=$fcmToken");
//     final success = await fcmService.updateFcmToken(userId, fcmToken);
//     if (success) {
//       Logger().i("✅ FCM 토큰 업데이트 완료");
//     } else {
//       Logger().e("❌ FCM 토큰 업데이트 실패");
//     }
//   }

//   // Future<UserModel?> updateProfileDetails({
//   //   required String userId,
//   //   String? company,
//   //   List<String>? interests,
//   //   List<String>? partnerTypes,
//   // }) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final updatedUser = await authService.updateProfileDetails(
//   //       userId: userId,
//   //       company: company,
//   //       interests: interests,
//   //       partnerTypes: partnerTypes,
//   //     );
//   //     if (updatedUser != null) {
//   //       Logger().i("✅ 프로필 업데이트 성공 (추가 정보): ${updatedUser.toJson()}");
//   //       state = AsyncValue.data(updatedUser);
//   //       return updatedUser;
//   //     } else {
//   //       throw Exception("프로필 업데이트 실패 (추가 정보)");
//   //     }
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   //   return null;
//   // }

//   /// **✅ 로그인된 유저 정보 불러오기 (토큰 기반)**
//   Future<void> fetchUserData() async {
//     state = const AsyncValue.loading();
//     try {
//       final user = await authService.fetchUserData();
//       state = AsyncValue.data(user);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **📌 userId 기반으로 유저 정보 가져오기**
//   Future<UserModel?> fetchUserProfile(String? userId) async {
//     if (userId?.isEmpty ?? true) {
//       throw Exception("유저 정보를 가져올 수 없습니다.");
//     }

//     try {
//       final user = await authService.getUserProfile(userId!);
//       if (user == null) {
//         throw Exception("유저 정보를 가져올 수 없습니다.");
//       }
//       return user;
//     } catch (e) {
//       throw Exception("유저 정보를 가져오는 중 오류 발생: $e");
//     }
//   }

//   /// **📌 유저 정보를 가져오는 FutureProvider**
//   final userProfileProvider =
//       FutureProvider.family<UserModel?, String>((ref, userId) async {
//     return await ref
//         .watch(authControllerProvider.notifier)
//         .fetchUserProfile(userId);
//   });

//   Future<void> signInWithKakao() async {
//     state = const AsyncValue.loading();
//     try {
//       // Call the Kakao OAuth method from AuthService (which returns a bool)
//       final result = await authService.signInWithKakao();
//       if (result) {
//         // After OAuth, fetch the user data to update state
//         final user = await authService.fetchUserData();
//         if (user != null) {
//           state = AsyncValue.data(user);
//         } else {
//           state = AsyncValue.error(
//               "Kakao 로그인 실패: 사용자 정보를 불러올 수 없습니다.", StackTrace.current);
//         }
//       } else {
//         state = AsyncValue.error("Kakao 로그인 실패", StackTrace.current);
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ Google 소셜 로그인**
//   Future<void> signInWithGoogle() async {
//     state = const AsyncValue.loading();
//     try {
//       // 🔥 Google 로그인 요청
//       final response = await authService.signInWithGoogle();
//       Logger().i("🔥 Google 로그인 응답: $response");

//       // ✅ 로그인한 사용자 정보 가져오기
//       UserModel? user = await authService.fetchUserData();

//       if (user == null) {
//         Logger().w("⚠️ 유저 정보 없음. 자동 회원가입 진행...");
//         user = await authService.signUpWithGoogle(
//           accessToken:
//               (response?['response'] as AuthResponse?)?.session?.accessToken ??
//                   "",
//           idToken: (response?['idToken'] as String?) ?? "",
//           // .session?.providerToken ?? "",
//         );
//       }

//       if (user != null) {
//         state = AsyncValue.data(user);
//       } else {
//         throw Exception("Google 로그인 실패: 사용자 정보를 불러올 수 없습니다.");
//       }
//     } catch (e, stackTrace) {
//       Logger().e("❌ Google 로그인 실패: $e");
//       state = AsyncValue.error(e, stackTrace);
//     }
//   }

//   // Future<void> signInWithGoogle() async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     // AuthService의 Google 로그인 메소드 호출 (AuthResponse 반환)
//   //     final response = await authService.signInWithGoogle();
//   //     Logger().i("🔥 Google 로그인 응답: $response");
//   //     // 로그인 후 저장된 토큰 등을 기반으로 사용자 정보를 가져옴
//   //     final user = await authService.fetchUserData();
//   //     if (user != null) {
//   //       state = AsyncValue.data(user);
//   //     } else {
//   //       state = AsyncValue.error(
//   //           "Google 로그인 실패: 사용자 정보를 불러올 수 없습니다.", StackTrace.current);
//   //     }
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ Apple 소셜 로그인**
//   Future<void> signInWithApple() async {
//     state = const AsyncValue.loading();
//     try {
//       // AuthService의 Apple 로그인 메소드 호출 (AuthResponse 반환)
//       final response = await authService.signInWithApple();
//       // 로그인 후 저장된 토큰 등을 기반으로 사용자 정보를 가져옴
//       final user = await authService.fetchUserData();
//       if (user != null) {
//         state = AsyncValue.data(user);
//       } else {
//         state = AsyncValue.error(
//             "Apple 로그인 실패: 사용자 정보를 불러올 수 없습니다.", StackTrace.current);
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 유저의 FullName 업데이트**
//   Future<void> updateFullName(String userId, String fullName) async {
//     state = const AsyncValue.loading();
//     try {
//       final response = await authService.updateUserProfile(
//         userId: userId,
//         fullName: fullName,
//       );

//       if (response) {
//         Logger().i("✅ FullName 업데이트 성공: $fullName");

//         // 최신 유저 정보 가져오기
//         await fetchUserData();
//       } else {
//         throw Exception("FullName 업데이트 실패");
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
// }

// /// **📌 AuthService Provider**
// final authServiceProvider = Provider<AuthService>((ref) {
//   final authRepository = AuthRepository(apiClient: ApiClient());
//   return AuthService(authRepository: authRepository);
// });
