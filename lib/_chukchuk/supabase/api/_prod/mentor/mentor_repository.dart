import 'package:dio/dio.dart';
import 'package:lms_app/_chukchuk/model/_prod/mentor_model.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:logger/logger.dart';

class MemberRepository {
  final ApiClient apiClient;

  MemberRepository({required this.apiClient});

  /// ✅ [POST] /api/members/temp/id
  /// 아이디 인증 메일 보내기 (존재 여부 체크)
  Future<bool> sendVerificationEmail(String userId) async {
    try {
      final response = await apiClient.post(
        '/members/temp/id',
        data: {'id': userId},
      );

      if (response.statusCode == 201 &&
          response.data['result']?.toString().toUpperCase() == 'TRUE') {
        Logger().i("✅ 인증 메일 발송 성공");
        return true;
      }

      Logger().w("⚠️ 인증 메일 발송 실패 또는 존재하지 않음");
      return false;
    } catch (e) {
      Logger().e("❌ 인증 메일 발송 중 오류: $e");
      return false;
    }
  }

  /// ✅ [POST] /api/members
  /// 사용자 등록 (회원가입)
  Future<Member?> registerMember({
    required String id,
    required String password,
    List<String>? reasonContentList,
    List<String>? interestJobContentList,
    List<String>? interestCompanyContentList,
  }) async {
    try {
      final response = await apiClient.post(
        '/members',
        data: {
          'id': id,
          'password': password,
          'reasonContentList': reasonContentList ?? [],
          'interestJobContentList': interestJobContentList ?? [],
          'interestCompanyContentList': interestCompanyContentList ?? [],
        },
      );

      if (response.statusCode == 201) {
        Logger().i("✅ 회원가입 성공");
        return Member.fromJson(response.data);
      }

      Logger().e("❌ 회원가입 실패: ${response.statusMessage}");
      return null;
    } catch (e) {
      Logger().e("❌ 회원가입 중 오류: $e");
      return null;
    }
  }

  Future<bool> registerMentor(Mentor mentor) async {
    try {
      final response = await apiClient.post('/mentors', data: mentor.toJson());

      if (response.statusCode == 201) {
        Logger().i("✅ 멘토 등록 성공");
        return true;
      }
      Logger().e("❌ 멘토 등록 실패: ${response.statusMessage}");
      return false;
    } catch (e) {
      Logger().e("❌ 멘토 등록 예외: $e");
      return false;
    }
  }
}
