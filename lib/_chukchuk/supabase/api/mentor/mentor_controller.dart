import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lms_app/_chukchuk/model/career_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_repository.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_service.dart';
import 'package:lms_app/_chukchuk/supabase/model/career.dart';
import 'package:logger/logger.dart';

/// **📌 현재 로그인한 유저의 멘토 계정 목록 Provider**
final currentMentorsProvider = Provider<List<Mentor>>((ref) {
  final mentorState = ref.watch(mentorControllerProvider);

  return mentorState.when(
    data: (mentors) => mentors, // ✅ 데이터가 있을 경우 반환
    loading: () => [], // ✅ 로딩 중에는 빈 리스트 반환
    error: (_, __) => [], // ✅ 에러 발생 시 빈 리스트 반환
  );
});

/// **📌 ExpertService Provider**
final mentorServiceProvider = Provider<MentorService>((ref) {
  final mentorRepository = MentorRepository(apiClient: ApiClient());
  return MentorService(mentorRepository: mentorRepository);
});

/// **📌 ExpertController Provider**
final mentorControllerProvider =
    StateNotifierProvider<MentorController, AsyncValue<List<Mentor>>>((ref) {
  final mentorService = ref.watch(mentorServiceProvider);
  return MentorController(mentorService);
});

final mentorBookmarkStatusProvider =
    FutureProvider.family<bool, ({int menteeIdx, int mentorIdx})>(
        (ref, input) async {
  final controller = ref.watch(mentorControllerProvider.notifier);
  return controller.fetchBookmarkStatus(
    menteeIdx: input.menteeIdx,
    mentorIdx: input.mentorIdx,
  );
});

/// **📌 멘토 커리어 목록 Provider**
final mentorCareersProvider =
    FutureProvider.family<List<Career>, int>((ref, mentorIdx) async {
  final mentorService = ref.watch(mentorServiceProvider);
  return await mentorService.getMentorCareers(mentorIdx);
});

/// **📌 개별 전문가 프로필 Provider**
final mentorProfileProvider =
    FutureProvider.family<Mentor?, int>((ref, userIdx) async {
  // FutureProvider.family<Mentor?, int>((ref, mentorIdx) async {
  final mentorService = ref.watch(mentorServiceProvider);
  return await mentorService.getMentorProfileByUserId(userIdx);
  // getMentorProfile(mentorIdx);
});

/// **📌 전문가 등록 컨트롤러**
class MentorController extends StateNotifier<AsyncValue<List<Mentor>>> {
  final MentorService mentorService;

  MentorController(this.mentorService) : super(const AsyncValue.loading()) {
    fetchMentors();
  }

  /// **✅ 전문가 등록**
  Future<void> registerMentor({
    required String userId,
    required String company,
    required String jobTitle,
    required int experience,
    String? education,
    List<String>? awards,
    List<String>? activities,
    List<String>? benefits,
  }) async {
    try {
      final success = await mentorService.registerMentor(
        userId: userId,
        company: company,
        jobTitle: jobTitle,
        experience: experience,
        education: education,
        awards: awards,
        activities: activities,
        benefits: benefits,
      );

      if (success) {
        Logger().i("✅ 전문가 등록 성공");
        await fetchMentors(); // 등록 후 목록 갱신
      } else {
        Logger().e("❌ 전문가 등록 실패");
      }
    } catch (e) {
      Logger().e("❌ 전문가 등록 중 오류 발생: $e");
    }
  }

  /// ✅ **선택한 경력을 mentors_career 테이블에 등록**
  Future<void> submitMentorCareers({
    required int mentorIdx,
    required List<Map<String, dynamic>> selectedCareers,
  }) async {
    try {
      List<Map<String, dynamic>> formattedCareers =
          selectedCareers.map((career) {
        return {
          "mentor_id": career["id"],
          "company": career["company"],
          "job_title": career["position"], // `position`을 `job_title`로 매핑
          "start_date":
              career.containsKey("start_date") && career["start_date"] != null
                  ? career["start_date"]
                  : DateFormat("yyyy-MM-dd").format(DateTime.now()), // 기본값 설정
          "end_date":
              career.containsKey("end_date") && career["end_date"] != null
                  ? career["end_date"]
                  : DateFormat("yyyy-MM-dd").format(DateTime.now()), // 기본값 설정
          "experience": career.containsKey("years")
              ? int.tryParse(
                      career["years"].replaceAll(RegExp(r'[^0-9]'), '')) ??
                  0
              : 0,
          "verification_status": "pending",
          "verification_proof": null,
          "created_at":
              DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()),
        };
      }).toList();

      final success = await mentorService.registerMentorCareer(
        userIdx: mentorIdx,
        careers: formattedCareers,
      );

      if (success) {
        Logger().i("✅ 멘토 경력 등록 성공: ${formattedCareers.length}건");
      } else {
        Logger().e("❌ 멘토 경력 등록 실패");
      }
    } catch (e) {
      Logger().e("⛔ 멘토 경력 등록 중 오류 발생: $e");
    }
  }

  /// **📌 전문가 목록 가져오기**
  Future<void> fetchMentors() async {
    state = const AsyncValue.loading();
    try {
      final mentors = await mentorService.getMentors();
      state = AsyncValue.data(mentors);
      Logger().i("✅ 전문가 목록 가져오기 성공 1(${mentors.length}명)");
    } catch (e) {
      Logger().e("❌ 전문가 목록 가져오기 실패 1: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<Mentor?> fetchMentorProfile(int mentorIdx) async {
    state = const AsyncValue.loading();
    Logger().i("멘토 프로필 가져오기 시작: $mentorIdx");
    try {
      final mentor = await mentorService.getMentorProfileByUserId(mentorIdx);
      // getMentorProfile(mentorIdx);
      if (mentor == null) return null;
      state = AsyncValue.data([mentor]);
      Logger().i("✅ 전문가 프로필 가져오기 성공 (${mentor?.name}님)");
    } catch (e) {
      Logger().e("❌ 전문가 목록 가져오기 실패 2: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
    return null;
  }

  Future<List<Mentor>> fetchMentorsByUserId(int userIdx) async {
    state = const AsyncValue.loading();
    try {
      final mentors = await mentorService.getMentorsByUserId(userIdx);
      state = AsyncValue.data(mentors);
      Logger().i("✅ 전문가 목록 가져오기 성공 3 (${mentors.length}명)");
      return mentors;
    } catch (e) {
      Logger().e("❌ 전문가 목록 가져오기 실패 3: $e");
      state = AsyncValue.error(e, StackTrace.current);
      return [];
    }
  }

  /// **✅ 전문가 프로필 가져오기**
  Future<void> getExpertProfile(int mentorIdx) async {
    state = const AsyncValue.loading();
    try {
      final mentor = await mentorService.getMentorProfile(mentorIdx);
      if (mentor == null) return;
      state = AsyncValue.data([mentor]);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// ✅ **멘토 프로필 업데이트**
  Future<bool> updateMentorProfile(
      int userIdx, Map<String, dynamic> updates) async {
    try {
      final success = await mentorService.updateMentorProfile(
          userIdx: userIdx, updates: updates);
      if (success) {
        await fetchMentorProfile(userIdx); // 업데이트 후 다시 조회
      }
      return success; // ✅ Ensure a boolean is returned
    } catch (e) {
      Logger().e("❌ 멘토 프로필 업데이트 실패: $e");
      return false; // ✅ Return false on failure
    }
  }

  /// ✅ **닉네임 변경**
  Future<bool> updateNickname(int userIdx, String newNickname) async {
    try {
      final success = await mentorService.updateUserNickname(
          userIdx: userIdx, newNickname: newNickname);
      if (success) {
        await fetchMentorProfile(userIdx);
      }
      return success; // ✅ 성공 여부 반환
    } catch (e) {
      Logger().e("❌ 닉네임 변경 실패: $e");
      return false; // ✅ 실패 시 false 반환
    }
  }

  /// ✅ **멘토의 모든 커리어 가져오기**
  Future<List<Career>> fetchMentorCareers(int mentorIdx) async {
    try {
      final careers = await mentorService.getMentorCareers(mentorIdx);
      Logger().i("✅ 멘토 커리어 가져오기 성공 (${careers.length}건)");
      return careers;
    } catch (e) {
      Logger().e("❌ 멘토 커리어 가져오기 실패: $e");
      return [];
    }
  }

  Future<bool> fetchBookmarkStatus({
    required int menteeIdx,
    required int mentorIdx,
  }) async {
    try {
      final isBookmarked = await mentorService.isBookmarked(
        menteeIdx: menteeIdx,
        mentorIdx: mentorIdx,
      );
      Logger().i("✅ 북마크 여부 확인 결과: $isBookmarked");
      return isBookmarked;
    } catch (e) {
      Logger().e("❌ 북마크 상태 확인 중 오류: $e");
      return false;
    }
  }
}
