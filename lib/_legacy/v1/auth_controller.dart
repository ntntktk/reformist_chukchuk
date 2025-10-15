// import 'package:flutter/widgets.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/auth/auth_repository.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/user.dart';
// import 'package:logger/logger.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'auth_service.dart';
// // import '../models/user_model.dart';

// /// **📌 AuthController Provider**
// final authControllerProvider =
//     StateNotifierProvider<AuthController, AsyncValue<UserModel?>>((ref) {
//   final authService = ref.watch(authServiceProvider);
//   Logger().i("🔥 AuthController 생성: $authService");
//   return AuthController(authService);
// });

// /// **📌 AuthController (로그인/회원가입/프로필 관리)**
// class AuthController extends StateNotifier<AsyncValue<UserModel?>> {
//   final AuthService authService;

//   AuthController(this.authService) : super(const AsyncValue.loading());

//   // AuthController(this.authService) : super(const AsyncValue.loading()) {
//   //   _loadUserData(context: context); // ✅ 앱 실행 시 자동 로그인 시도
//   // }
//   // : super(const AsyncValue.data(null));

//   /// **✅ 앱 실행 시 자동 로그인 시도**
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

//   /// **✅ 로그아웃**
//   // Future<void> signOut() async {
//   //   Logger().i("🚪 로그아웃 요청");

//   //   state = const AsyncValue.loading();
//   //   try {
//   //     await authService.signOut();
//   //     final prefs = await SharedPreferences.getInstance();
//   //     await prefs.remove('access_token');
//   //     await prefs.remove('refresh_token');

//   //     state = const AsyncValue.data(null);
//   //     Logger().i("✅ 로그아웃 성공");
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ 유저 프로필 업데이트**
//   Future<void> updateUserProfile({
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
//       } else {
//         throw Exception("프로필 업데이트 실패");
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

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

//   // Future<void> fetchUserProfile(String? userId) async {
//   //   state = const AsyncValue.loading();
//   //   if (userId == null) {
//   //     state = AsyncValue.error("유저 정보를 가져올 수 없습니다.", StackTrace.current);
//   //     return;
//   //   }
//   //   try {
//   //     final user = await authService.getUserProfile(userId);
//   //     if (user != null) {
//   //       state = AsyncValue.data(user);
//   //     } else {
//   //       state = AsyncValue.error("유저 정보를 가져올 수 없습니다.", StackTrace.current);
//   //     }
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }
// }

// /// **📌 AuthService Provider**
// final authServiceProvider = Provider<AuthService>((ref) {
//   final authRepository = AuthRepository(apiClient: ApiClient());
//   return AuthService(authRepository: authRepository);
// });

// // final authControllerProvider =
// //     StateNotifierProvider<AuthController, AsyncValue<UserModel?>>((ref) {
// //   final authService = ref.watch(authServiceProvider);
// //   Logger().i("🔥 AuthController 생성: $authService");
// //   return AuthController(authService);
// // });

// // class AuthController extends StateNotifier<AsyncValue<UserModel?>> {
// //   final AuthService authService;

// //   AuthController(this.authService)
// //       : super(
// //           const AsyncValue.data(null),
// //           // const AsyncValue.loading(),
// //         );

// //   /// **📌 회원가입**
// //   Future<void> signUp(String email, String password) async {
// //     state = const AsyncValue.loading();
// //     try {
// //       final user = await authService.signUp(email, password);
// //       state = AsyncValue.data(user);
// //       Logger().i("✅ 회원가입 성공: $user");
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }

// //   /// **📌 로그인**
// //   /// **📌 로그인 (토큰 저장)**
// //   Future<void> signIn(String email, String password) async {
// //     Logger().i("🔥 로그인 요청: $email");

// //     state = const AsyncValue.loading();
// //     try {
// //       final user = await authService.signIn(email, password);

// //       if (user != null) {
// //         Logger().i("✅ 로그인 성공: $user");

// //         final prefs = await SharedPreferences.getInstance();
// //         await prefs.setString('access_token', user.accessToken ?? "");
// //         await prefs.setString('refresh_token', user.refreshToken ?? "");

// //         state = AsyncValue.data(user);
// //       } else {
// //         state = AsyncValue.error("로그인 실패", StackTrace.current);
// //       }
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }

// //   /// **📌 유저 프로필 업데이트 (Supabase `users` 테이블)**
// //   Future<void> updateUserProfile({
// //     required String userId,
// //     String? fullName,
// //     String? avatarUrl,
// //     String? role,
// //   }) async {
// //     state = const AsyncValue.loading();
// //     try {
// //       final response = await authService.updateUserProfile(
// //         userId: userId,
// //         fullName: fullName,
// //         avatarUrl: avatarUrl,
// //         role: role,
// //       );

// //       if (response) {
// //         Logger().i("✅ 프로필 업데이트 성공: $fullName, $avatarUrl, $role");

// //         // 유저 정보 다시 불러오기
// //         final updatedUser = await authService.getUserProfile(userId);
// //         state = AsyncValue.data(updatedUser);
// //       } else {
// //         throw Exception("프로필 업데이트 실패");
// //       }
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }

// //   // Future<void> signIn(String email, String password) async {
// //   //   Logger().i("🔥 로그인 요청: $email, $password");

// //   //   state = const AsyncValue.loading();
// //   //   try {
// //   //     final user = await authService.signIn(email, password);

// //   //     if (user != null) {
// //   //       Logger().i("✅ 로그인 성공: $user");
// //   //       state = AsyncValue.data(user); // ✅ `UserModel` 객체 그대로 사용
// //   //     } else {
// //   //       state = AsyncValue.error("로그인 실패", StackTrace.current);
// //   //     }
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e, StackTrace.current);
// //   //   }
// //   // }
// // }

// // /// **📌 Riverpod Provider 설정**
// // final authServiceProvider = Provider<AuthService>((ref) {
// //   final authRepository = AuthRepository(apiClient: ApiClient());
// //   return AuthService(authRepository: authRepository);
// // });
