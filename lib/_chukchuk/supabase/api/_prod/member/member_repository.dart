import 'package:dio/dio.dart';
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

  /// ✅ [PUT] /api/members/ckeck/id/code
  /// 인증번호 확인
  Future<bool> verifyIdCode({
    required String id,
    required String code,
  }) async {
    try {
      final response = await apiClient.patch(
        '/members/ckeck/id/code',
        data: {'id': id, 'code': code},
      );
      if (response.statusCode == 200) {
        Logger().i("✅ 인증번호 확인 성공");
        return true;
      }
      return false;
    } catch (e) {
      Logger().e("❌ 인증번호 확인 실패: $e");
      return false;
    }
  }

  /// ✅ [GET] /api/members/check/id/{id}
  /// 아이디 중복 확인
  Future<bool> checkUserIdAvailable(String id) async {
    try {
      final response = await apiClient.get('/members/check/id/$id');
      if (response.statusCode == 200 && response.data['available'] == true) {
        Logger().i("✅ 아이디 사용 가능");
        return true;
      }
      return false;
    } catch (e) {
      Logger().e("❌ 아이디 중복 확인 실패: $e");
      return false;
    }
  }

  /// ✅ [GET] /api/members/{idx}
  /// 사용자 정보 조회
  Future<Member?> getMemberByIdx(int idx) async {
    try {
      final response = await apiClient.get('/members/$idx');
      if (response.statusCode == 200) {
        Logger().i("✅ 사용자 정보 조회 성공");
        return Member.fromJson(response.data);
      }
      return null;
    } catch (e) {
      Logger().e("❌ 사용자 정보 조회 실패: $e");
      return null;
    }
  }

  /// ✅ [PUT] /api/members/{idx}
  /// 사용자 정보 수정
  Future<bool> updateMemberInfo(int idx, Map<String, dynamic> updates) async {
    try {
      final response = await apiClient.patch('/members/$idx', data: updates);
      if (response.statusCode == 200) {
        Logger().i("✅ 사용자 정보 수정 성공");
        return true;
      }
      return false;
    } catch (e) {
      Logger().e("❌ 사용자 정보 수정 실패: $e");
      return false;
    }
  }

  /// ✅ [DELETE] /api/members/{idx}
  /// 사용자 탈퇴
  Future<bool> deleteMember(int idx) async {
    try {
      final response = await apiClient.delete('/members/$idx');
      if (response.statusCode == 200 || response.statusCode == 204) {
        Logger().i("✅ 사용자 탈퇴 성공");
        return true;
      }
      return false;
    } catch (e) {
      Logger().e("❌ 사용자 탈퇴 실패: $e");
      return false;
    }
  }
}
