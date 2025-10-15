import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/util/constant.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// import '../models/user_model.dart';

class AuthService {
  final AuthRepository authRepository;

  AuthService({required this.authRepository});

  /// **📌 회원가입 처리**
  Future<Member?> signUp(String email, String password) async {
    return await authRepository.signUp(email, password);
  }

  /// **📌 로그인 처리**
  /// **📌 로그인 처리 (UserModel 반환)**
  Future<Member?> signIn(String email, String password) async {
    return await authRepository.signIn(email, password);
  }

  /// **📌 구글 소셜 로그인**
  Future<Map<String, dynamic>?>
      // Future<AuthResponse?>
      signInWithGoogle() async {
    try {
      // ✅ 환경 변수에서 클라이언트 ID 불러오기
      const webClientId = Constants.webClientId;
      const iosClientId = Constants.iosClientId;

      // ✅ Google Sign-In 객체 생성
      final googleSignIn = GoogleSignIn(
        clientId: iosClientId, // iOS 클라이언트 ID
        serverClientId: webClientId, // 웹 클라이언트 ID
      );

      // ✅ 사용자 로그인 시도
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        Logger().i("Google sign-in canceled.");
        throw Exception("User canceled Google sign-in.");
      }

      // ✅ 로그인 성공 후 인증 정보 가져오기
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final String? accessToken = googleAuth.accessToken;
      final String? idToken = googleAuth.idToken;

      if (accessToken == null || idToken == null) {
        Logger().e("Google sign-in failed: Missing tokens.");
        throw Exception("Google sign-in failed: Missing tokens.");
      }

      // ✅ Supabase에 OAuth 인증 요청
      final AuthResponse response =
          await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );

      // ✅ 로그인 성공 후 사용자 정보 가져오기
      Logger().i("Google sign-in response: $response idToken: $idToken");

      return {
        "response": response,
        "idToken": idToken,
      };
    } catch (e) {
      // ✅ 오류 로깅 및 UI 알림
      Logger().e("Google sign-in error: $e");
      // debugPrint("Google sign-in error: $e");
      return null;
    }
  }

  /// **📌 애플 소셜 로그인**
  Future<AuthResponse> signInWithApple() async {
    final rawNonce = Supabase.instance.client.auth.generateRawNonce();
    final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: hashedNonce,
    );

    final idToken = credential.identityToken;
    if (idToken == null) {
      throw Exception("No ID Token received from Apple.");
    }

    final response = await Supabase.instance.client.auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: idToken,
      nonce: rawNonce,
    );
    return response;
  }

  Future<bool> signInWithKakao() async {
    final result = await Supabase.instance.client.auth.signInWithOAuth(
      OAuthProvider.kakao,
      redirectTo: 'io.supabase.flutter://callback',
    );
    return result;
  }

  /// **📌 유저 프로필 업데이트**
  Future<bool> updateUserProfile({
    required int userIdx,
    String? fullName,
    String? avatarUrl,
    String? role,
  }) async {
    return await authRepository.updateUserProfile(
      userIdx: userIdx,
      fullName: fullName,
      avatarUrl: avatarUrl,
      role: role,
    );
  }

  /// **📌 유저 정보 불러오기**
  Future<Member?> getUserProfile(int userIdx) async {
    return await authRepository.getUserProfile(userIdx);
  }

  /// **📌 로그인된 사용자 정보 가져오기**
  Future<Member?> fetchUserData({BuildContext? context}) async {
    return await authRepository.fetchUserData(context: context);
  }

  /// **📌 로그아웃**
  Future<void> signOut() async {
    await authRepository.signOut();

    // ✅ 로그아웃 시 저장된 토큰 삭제
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
  }

  /// **📌 유저 프로필 추가 정보 업데이트 (Service)**
  /// **✅ 유저 프로필 추가 정보 업데이트**
  Future<Member?> updateProfileDetails({
    required int userIdx,
    String? currentJob,
    String? company,
    int? experienceYears,
    List<String>? pastCompanies,
    List<String>? interestJobs,
    List<String>? interestCompanies,
    List<String>? networkingPreferences,
  }) async {
    final response = await authRepository.updateProfileDetails(
      userIdx: userIdx,
      currentJob: currentJob,
      company: company,
      experienceYears: experienceYears,
      pastCompanies: pastCompanies,
      interestJobs: interestJobs,
      interestCompanies: interestCompanies,
      networkingPreferences: networkingPreferences,
    );

    if (response) {
      return await getUserProfile(userIdx);
    }
    return null;
  }

  /// **📌 Google 회원가입 (자동 프로필 생성)**
  Future<Member?> signUpWithGoogle(
      {required String accessToken, required String idToken}) async {
    return await authRepository.signUpWithGoogle(
        accessToken: accessToken, idToken: idToken);
  }
}
