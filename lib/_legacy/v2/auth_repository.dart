// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:lms_app/_chukchuk/page/login/LoginScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/model/user.dart';
// import 'package:logger/logger.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../api_client.dart';
// // import '../models/user_model.dart';

// class AuthRepository {
//   final ApiClient apiClient;

//   AuthRepository({required this.apiClient});

//   /// **📌 회원가입 API 호출**
//   Future<UserModel?> signUp(String email, String password) async {
//     // state = const AsyncValue.loading();
//     try {
//       final response = await apiClient.post('/auth/signup', data: {
//         'email': email,
//         'password': password,
//         // 'options': {
//         //   'redirectTo':
//         //       'https://agora-transcription-server.vercel.app/auth/callback' // ✅ Vercel 배포 URL 적용
//         // }
//       });

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Logger().i("✅ 회원가입 성공: ${response.data}");
//         return UserModel.fromJson(response.data);
//       } else {
//         throw Exception("회원가입 실패");
//       }
//     } catch (e) {
//       throw Exception('회원가입 실패: $e');
//       // state = AsyncValue.error(e, StackTrace.current);
//     }
//     // return null;
//   }

//   /// **📌 로그인 API 호출**
//   Future<UserModel?> signIn(String email, String password) async {
//     try {
//       final response = await apiClient.post('/auth/signin', data: {
//         'email': email,
//         'password': password,
//       });

//       Logger().i("🔥 상태 코드: ${response.statusCode}");

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;

//         // ✅ 토큰 저장 추가
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('access_token', data['access_token']);
//         await prefs.setString('refresh_token', data['refresh_token']);

//         final userId = data['user']['id'];

//         Logger().i("✅ 로그인 성공 유저 정보: ${data['user']}");

//         // ✅ 유저 프로필 가져오기
//         UserModel? userProfile = await getProfile(userId);

//         // ✅ 프로필이 없으면 자동 생성
//         if (userProfile == null) {
//           Logger().w("⚠️ 유저 프로필이 존재하지 않음. 자동 생성 진행...");
//           await createProfile(userId, data['user']['email'], "user");
//           userProfile = await getProfile(userId);
//         }

//         Logger().i("✅ Access Token, Refresh Token 저장 완료");

//         // ✅ `userProfile`과 `토큰`을 포함하여 반환
//         return userProfile?.copyWith(
//           accessToken: data['access_token'],
//           refreshToken: data['refresh_token'],
//         );
//       }
//       return null;
//     } catch (e) {
//       throw Exception('로그인 실패: $e');
//     }
//   }

//   /// **📌 프로필 등록 (회원가입 후 실행)**
//   Future<UserModel?> createProfile(
//       String userId, String fullName, String role) async {
//     try {
//       final response = await apiClient.post('/auth/profile', data: {
//         'id': userId,
//         'full_name': fullName,
//         'role': role,
//       });

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         return UserModel.fromJson(response.data);
//       }
//       return null;
//     } catch (e) {
//       throw Exception('프로필 등록 실패: $e');
//     }
//   }

//   /// **📌 유저 프로필 가져오기**
//   Future<UserModel?> getProfile(String userId) async {
//     Logger().i("🔥 프로필 조회 요청: $userId");
//     try {
//       final response = await apiClient.get('/auth/profile/$userId');
//       Logger().i("🔥 프로필 조회 상태 코드: ${response.statusCode}");

//       if (response.statusCode == 200) {
//         Logger().i("✅ 프로필 조회 성공: ${response.data}");
//         return UserModel.fromJson(response.data);
//       }
//       return null;
//     } catch (e) {
//       throw Exception('프로필 조회 실패: $e');
//     }
//   }

//   /// **📌 유저 프로필 업데이트**
//   Future<UserModel?> updateProfile(
//       String userId, String fullName, String? avatarUrl) async {
//     try {
//       final response = await apiClient.patch('/auth/profile/$userId', data: {
//         'full_name': fullName,
//         'avatar_url': avatarUrl,
//       });

//       if (response.statusCode == 200) {
//         return UserModel.fromJson(response.data);
//       }
//       return null;
//     } catch (e) {
//       throw Exception('프로필 업데이트 실패: $e');
//     }
//   }

//   /// **📌 유저 프로필 업데이트 요청**
//   Future<bool> updateUserProfile({
//     required String userId,
//     String? fullName,
//     String? avatarUrl,
//     String? role,
//   }) async {
//     try {
//       final response = await apiClient.patch('/auth/update-profile', data: {
//         'id': userId,
//         'full_name': fullName,
//         'avatar_url': avatarUrl,
//         'role': role,
//       });

//       return response.statusCode == 200;
//     } catch (e) {
//       throw Exception("프로필 업데이트 실패: $e");
//     }
//   }

//   /// **📌 유저 정보 가져오기**
//   Future<UserModel?> getUserProfile(String userId) async {
//     try {
//       final response = await apiClient.get('/auth/profile/$userId');
//       // final response = await apiClient.get('/user-profile/$userId');
//       if (response.statusCode == 200) {
//         return UserModel.fromJson(response.data);
//       }
//       return null;
//     } catch (e) {
//       throw Exception("유저 정보 불러오기 실패: $e");
//     }
//   }

//   /// **📌 로그인된 사용자 정보 가져오기**
//   Future<UserModel?> fetchUserData({BuildContext? context}) async {
//     final prefs = await SharedPreferences.getInstance();
//     String? accessToken = prefs.getString('access_token');
//     String? refreshToken = prefs.getString('refresh_token');

//     if (accessToken == null) {
//       Logger().e("❌ Access Token 없음, 로그아웃 처리");
//       await _forceLogout();
//       return null;
//     }

//     Logger().i("🔥 Access Token: $accessToken");

//     try {
//       // ✅ `auth.users` 테이블에서 기본 정보 가져오기
//       final response = await apiClient.get('/auth/me', headers: {
//         'Authorization': 'Bearer $accessToken',
//       });

//       Logger().i("🔥 상태 코드: ${response.statusCode}");

//       if (response.statusCode == 200) {
//         final authUser = UserModel.fromJson(response.data);
//         final userId = authUser.id;

//         Logger().i("✅ auth.users 조회 성공: ${authUser.toJson()}");

//         // ✅ `users` 테이블에서 추가 프로필 정보 가져오기
//         UserModel? userProfile = await getProfile(userId);

//         // ✅ 프로필 정보가 없으면 자동 생성 후 다시 조회
//         if (userProfile == null) {
//           Logger().w("⚠️ 유저 프로필이 존재하지 않음. 자동 생성 진행...");
//           await createProfile(userId, authUser.email, "user");
//           userProfile = await getProfile(userId);
//         }

//         // ✅ 정보 병합 후 반환
//         final mergedUser = userProfile?.copyWith(
//           id: authUser.id,
//           email: authUser.email,
//           role: userProfile.role ?? authUser.role,
//           accessToken: accessToken, // ✅ 토큰 포함
//         );

//         Logger().i("✅ 최종 유저 정보 반환: ${mergedUser?.toJson()}");
//         return mergedUser;
//       } else if (response.statusCode == 401) {
//         // 🔥 토큰 만료 → Refresh Token으로 갱신 시도
//         Logger().w("⚠️ Access Token 만료, Refresh Token 사용하여 재발급 시도...");
//         bool refreshed = await _refreshToken(refreshToken);

//         if (refreshed) {
//           // ✅ 토큰 갱신 성공 → 재시도
//           accessToken = prefs.getString('access_token'); // 갱신된 Access Token
//           final retryResponse = await apiClient.get('/auth/me', headers: {
//             'Authorization': 'Bearer $accessToken',
//           });

//           if (retryResponse.statusCode == 200) {
//             return UserModel.fromJson(retryResponse.data);
//           }
//         }

//         Logger().e("❌ 토큰 갱신 실패, 로그아웃 필요");
//         await _forceLogout();
//         return null;
//       }

//       return null;
//     } catch (e) {
//       Logger().e("❌ 사용자 정보 불러오기 실패: $e");
//       await _forceLogout(); // ✅ 에러 발생 시 강제 로그아웃
//       return null;
//     }
//   }

//   Future<void> _forceLogout({BuildContext? context}) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('access_token');
//     await prefs.remove('refresh_token');

//     Logger().w("🚪 자동 로그아웃 처리됨 (토큰 만료)");

//     // ✅ 강제로 로그인 화면으로 이동
//     if (context != null) {
//       if (context.mounted) {
//         Navigator.of(context).pushAndRemoveUntil(
//           MaterialPageRoute(builder: (context) => const LoginScreen()),
//           (route) => false,
//         );
//       }
//     }
//   }

//   /// **📌 Refresh Token을 사용하여 Access Token 갱신**
//   Future<bool> _refreshToken(String? refreshToken) async {
//     try {
//       final response = await apiClient.post('/auth/refresh', data: {
//         'refresh_token': refreshToken,
//       });

//       if (response.statusCode == 200) {
//         final newAccessToken = response.data['access_token'];
//         final newRefreshToken = response.data['refresh_token'];

//         // ✅ 갱신된 토큰 저장
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('access_token', newAccessToken);
//         await prefs.setString('refresh_token', newRefreshToken);

//         Logger().i("✅ Access Token 갱신 성공");
//         return true;
//       }

//       return false;
//     } catch (e) {
//       Logger().e("❌ Refresh Token 갱신 실패: $e");
//       return false;
//     }
//   }

//   /// **📌 로그아웃**
//   Future<void> signOut() async {
//     try {
//       await apiClient.post('/auth/signout');
//     } catch (e) {
//       throw Exception("로그아웃 실패: $e");
//     }
//   }

//   /// **📌 유저 프로필 추가 정보 업데이트 (AuthRepository)**
//   /// **📌 유저 프로필 업데이트 요청**
//   Future<bool> updateProfileDetails({
//     required String userId,
//     String? currentJob,
//     String? company,
//     int? experienceYears,
//     List<String>? pastCompanies,
//     List<String>? interestJobs,
//     List<String>? interestCompanies,
//     List<String>? networkingPreferences,
//   }) async {
//     try {
//       final response =
//           await apiClient.patch('/auth/update-profile-details', data: {
//         'user_id': userId,
//         'current_job': currentJob,
//         'company': company,
//         'experience_years': experienceYears,
//         'past_companies': pastCompanies,
//         'interest_jobs': interestJobs,
//         'interest_companies': interestCompanies,
//         'networking_preferences': networkingPreferences,
//       });

//       return response.statusCode == 200;
//     } catch (e) {
//       throw Exception("프로필 업데이트 실패: $e");
//     }
//   }

//   /// **✅ Google 소셜 회원가입 & 로그인**
//   Future<UserModel?> signUpWithGoogle({
//     required String accessToken,
//     required String idToken,
//   }) async {
//     try {
//       final response = await apiClient.post('/auth/social-signin', data: {
//         'provider': 'google', // ✅ Google 로그인
//         'idToken': idToken,
//         'accessToken': accessToken, // ✅ 이제 서버에서 세션과 함께 반환됨
//       });

//       Logger().i("🔥 Google 로그인 상태 코드: ${response.statusCode}");
//       Logger().i("🔥 Google 로그인 응답: ${response.data}");

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;

//         // ✅ 토큰 저장
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('access_token', data['session']['access_token']);
//         await prefs.setString(
//             'refresh_token', data['session']['refresh_token']);

//         final authUser = UserModel.fromJson(data['profile']);
//         final userId = authUser.id;

//         // ✅ users 테이블에서 추가 프로필 정보 가져오기
//         UserModel? userProfile = await getProfile(userId);

//         // ✅ 프로필이 없으면 자동 생성
//         if (userProfile == null) {
//           Logger().w("⚠️ 프로필 없음, 자동 생성...");
//           await createProfile(userId, authUser.email, "user");
//           userProfile = await getProfile(userId);
//         }

//         return userProfile?.copyWith(accessToken: accessToken);
//       }
//     } catch (e) {
//       Logger().e("❌ Google 회원가입 실패: $e");
//     }

//     return null;
//   }

//   // Future<UserModel?> signUpWithGoogle(
//   //     {required String accessToken, required String idToken}) async {
//   //   final prefs = await SharedPreferences.getInstance();
//   //   String? localIdToken = prefs.getString('id_token');
//   //   String? localAccessToken = prefs.getString('access_token');

//   //   if (idToken == null) {
//   //     Logger().e("❌ Google ID Token 없음");
//   //     return null;
//   //   }

//   //   try {
//   //     final response = await apiClient.post('/auth/social-signin', data: {
//   //       'provider': 'google', // ✅ Google 로그인
//   //       'idToken': idToken,
//   //       // localIdToken ?? idToken,
//   //       'accessToken': accessToken,
//   //       // localAccessToken ?? accessToken, // 선택적 사용
//   //     });

//   //     Logger().i("🔥 Google 로그인 상태 코드: ${response.statusCode}");
//   //     Logger().i("🔥 Google 로그인 응답: ${response.data}");

//   //     if (response.statusCode == 200 || response.statusCode == 201) {
//   //       final data = response.data;
//   //       // ✅ 토큰 저장 추가
//   //       final prefs = await SharedPreferences.getInstance();
//   //       await prefs.setString('access_token', data['access_token']);
//   //       await prefs.setString('refresh_token', data['refresh_token']);

//   //       final authUser = UserModel.fromJson(response.data);
//   //       final userId = authUser.id;

//   //       // ✅ users 테이블에서 추가 프로필 정보 가져오기
//   //       UserModel? userProfile = await getProfile(userId);

//   //       // ✅ 프로필이 없으면 자동 생성
//   //       if (userProfile == null) {
//   //         Logger().w("⚠️ 프로필 없음, 자동 생성...");
//   //         await createProfile(userId, authUser.email, "user");
//   //         userProfile = await getProfile(userId);
//   //       }

//   //       return userProfile?.copyWith(accessToken: accessToken);
//   //     }
//   //   } catch (e) {
//   //     Logger().e("❌ Google 회원가입 실패: $e");
//   //   }

//   //   return null;
//   // }

//   // Future<UserModel?> signUpWithGoogle() async {
//   //   final prefs = await SharedPreferences.getInstance();
//   //   String? accessToken = prefs.getString('access_token');

//   //   if (accessToken == null) return null;

//   //   final response = await apiClient.get('/auth/me', headers: {
//   //     'Authorization': 'Bearer $accessToken',
//   //   });
//   //   Logger().i("🔥 상태 코드: ${response.statusCode}");

//   //   if (response.statusCode == 200 || response.statusCode == 201) {
//   //     // if (response.statusCode == 200) {
//   //     final authUser = UserModel.fromJson(response.data);
//   //     final userId = authUser.id;

//   //     // ✅ users 테이블에서 추가 프로필 정보 가져오기
//   //     UserModel? userProfile = await getProfile(userId);

//   //     // ✅ 프로필이 없으면 자동 생성
//   //     if (userProfile == null) {
//   //       Logger().w("⚠️ 프로필 없음, 자동 생성...");
//   //       await createProfile(userId, authUser.email, "user");
//   //       userProfile = await getProfile(userId);
//   //     }

//   //     return userProfile?.copyWith(accessToken: accessToken);
//   //   }
//   //   return null;
//   // }

//   // Future<UserModel?> updateProfileDetails({
//   //   required String userId,
//   //   String? company,
//   //   List<String>? interests,
//   //   List<String>? partnerTypes,
//   // }) async {
//   //   final response =
//   //       await apiClient.patch('/auth/update-profile-details', data: {
//   //     'id': userId,
//   //     'company': company,
//   //     'interests': interests,
//   //     'partner_types': partnerTypes,
//   //   });

//   //   if (response.statusCode == 200) {
//   //     return UserModel.fromJson(response.data);
//   //   } else {
//   //     throw Exception("프로필 추가 정보 업데이트 실패: ${response.data}");
//   //   }
//   // }
// }
