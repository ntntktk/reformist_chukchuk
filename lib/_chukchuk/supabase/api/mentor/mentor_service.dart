import 'package:lms_app/_chukchuk/model/career_model.dart';
import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_repository.dart';

class MentorService {
  final MentorRepository mentorRepository;

  MentorService({required this.mentorRepository});

  /// **📌 전문가 등록 요청**
  Future<bool> registerMentor({
    required String userId,
    required String company,
    required String jobTitle,
    required int experience,
    String? education,
    List<String>? awards,
    List<String>? activities,
    List<String>? benefits,
  }) async {
    return await mentorRepository.registerMentor(
      userId: userId,
      company: company,
      jobTitle: jobTitle,
      experience: experience,
      education: education,
      awards: awards,
      activities: activities,
      benefits: benefits,
    );
  }

  /// **✅ 멘토 커리어 등록 (Repository 호출)**
  Future<bool> registerMentorCareer({
    required int userIdx,
    required List<Map<String, dynamic>> careers,
  }) async {
    return await mentorRepository.addMentorCareer(
        userIdx: userIdx, careers: careers);
  }

  /// **📌 전문가 목록 가져오기**
  Future<List<Mentor>> getMentors() async {
    return await mentorRepository.getMentors();
  }

  Future<Mentor?> getMentorProfile(int mentorIdx) async {
    return await mentorRepository.getMentorProfile(mentorIdx);
  }

  Future<Mentor?> getMentorProfileByUserId(int userIdx) async {
    return await mentorRepository.getMentorProfileByUserId(userIdx);
  }

  /// ✅ **멘토 프로필 업데이트**
  Future<bool> updateMentorProfile({
    required int userIdx,
    required Map<String, dynamic> updates,
  }) async {
    return await mentorRepository.updateMentorProfile(
        userIdx: userIdx, updates: updates);
  }

  /// ✅ **닉네임 변경**
  Future<bool> updateUserNickname({
    required int userIdx,
    required String newNickname,
  }) async {
    return await mentorRepository.updateUserNickname(
        userIdx: userIdx, newNickname: newNickname);
  }

  /// ✅ **프로필 이미지 변경**
  Future<bool> updateUserProfileImage({
    required String userId,
    required String imageUrl,
  }) async {
    return await mentorRepository.updateUserProfileImage(
        userId: userId, imageUrl: imageUrl);
  }

  /// ✅ **멘토 경력 추가**
  Future<bool> addMentorCareer({
    required int userIdx,
    required List<Map<String, dynamic>> careers,
  }) async {
    return await mentorRepository.addMentorCareer(
        userIdx: userIdx, careers: careers);
  }

  /// ✅ 멘토 리뷰 가져오기
  Future<List<CoffeeChatReview>> getMentorReviews(String mentorId) async {
    return await mentorRepository.getMentorReviews(mentorId);
  }

  /// ✅ **멘토의 모든 커리어 가져오기**
  Future<List<Career>> getMentorCareers(int mentorIdx) async {
    return await mentorRepository.getMentorCareers(mentorIdx);
  }

  Future<List<Mentor>> getMentorsByUserId(int userIdx) async {
    return await mentorRepository.getMentorsByUserId(userIdx);
  }

  Future<bool> isBookmarked({
    required int menteeIdx,
    required int mentorIdx,
  }) async {
    return await mentorRepository.isBookmarked(
      menteeIdx: menteeIdx,
      mentorIdx: mentorIdx,
    );
  }
}
