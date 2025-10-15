// import 'package:dio/dio.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/mentor.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/review.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:logger/logger.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class MentorRepository {
//   final ApiClient apiClient;

//   MentorRepository({required this.apiClient});

//   /// **📌 전문가 등록 API 호출**
//   Future<bool> registerMentor({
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
//       final response = await apiClient.post('/mentors/register', data: {
//         'user_id': userId,
//         'company': company,
//         'job_title': jobTitle,
//         'experience': experience,
//         'education': education,
//         'awards': awards,
//         'activities': activities,
//         'benefits': benefits,
//       });

//       Logger().i("🚀 전문가 등록 요청: ${response.data}");

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Logger().i("✅ 전문가 등록 성공: ${response.data}");
//         return true;
//       }
//       return false;
//     } catch (e) {
//       Logger().e("❌ 전문가 등록 실패: $e");
//       return false;
//     }
//   }

//   /// **📌 전문가 목록 가져오기**
//   Future<List<MentorModel>> getMentors() async {
//     try {
//       final response = await apiClient.get('/mentors');

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         return data.map((mentor) => MentorModel.fromJson(mentor)).toList();
//       } else {
//         throw Exception("전문가 목록 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 전문가 목록 가져오기 실패: $e");
//       return [];
//     }
//   }

//   Future<MentorModel?> getMentorProfile(String mentorId) async {
//     try {
//       final response = await apiClient.get('/mentors/$mentorId');

//       if (response.statusCode == 200) {
//         return MentorModel.fromJson(response.data);
//       } else {
//         throw Exception("전문가 정보 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 전문가 정보 가져오기 실패: $e");
//       return null;
//     }
//   }

//   /// **📌 멘토 커리어 등록**
//   Future<bool> addMentorCareer({
//     required String userId,
//     required List<Map<String, dynamic>> careers,
//   }) async {
//     try {
//       final response = await apiClient.post('/mentors/$userId/careers', data: {
//         // "user_id": userId,
//         'careers': careers,
//       });

//       if ([200, 201, 204].contains(response.statusCode)) {
//         Logger().i("✅ 멘토 커리어 등록 성공: ${response.data}");

//         // ✅ 커리어 등록 성공 후 알림 전송 (예외 발생 방지)
//         try {
//           await sendApprovalNotification(userId);
//         } catch (e) {
//           Logger().w("⚠️ 승인 알림 전송 실패 (무시하고 진행): $e");
//         }

//         return true;
//       }

//       Logger().e("❌ 멘토 커리어 등록 실패: ${response.statusMessage}");
//       return false;
//     } on DioException catch (e) {
//       Logger().e("⛔ 멘토 커리어 등록 중 네트워크 오류 발생: ${e.response?.data ?? e.message}");
//       return false;
//     } catch (e) {
//       Logger().e("⛔ 예기치 않은 오류 발생: $e");
//       return false;
//     }
//   }

//   // Future<bool> addMentorCareer({
//   //   required String userId,
//   //   required List<Map<String, dynamic>> careers,
//   // }) async {
//   //   try {
//   //     final response = await apiClient.post('/mentors/career', data: {
//   //       'user_id': userId,
//   //       'careers': careers,
//   //     });

//   //     if (response.statusCode == 200 || response.statusCode == 201) {
//   //       Logger().i("✅ 멘토 커리어 등록 성공: ${response.data}");

//   //       // ✅ 커리어 등록 성공 후 알림 전송
//   //       await sendApprovalNotification(userId);

//   //       return true;
//   //     }

//   //     Logger().e("❌ 멘토 커리어 등록 실패: ${response.statusMessage}");
//   //     return false;
//   //   } catch (e) {
//   //     Logger().e("⛔ 멘토 커리어 등록 중 오류 발생: $e");
//   //     return false;
//   //   }
//   // }

//   /// **📌 "승인을 기다려주세요" 알림 전송**
//   Future<void> sendApprovalNotification(String userId) async {
//     try {
//       // 🔹 SharedPreferences에서 FCM 토큰 가져오기
//       final prefs = await SharedPreferences.getInstance();
//       String? fcmToken = prefs.getString('fcm_token');

//       // 🔹 FCM 토큰이 없으면 새로 요청
//       if (fcmToken == null) {
//         Logger().w("⚠️ FCM 토큰이 존재하지 않음. 새로 요청합니다...");

//         FirebaseMessaging messaging = FirebaseMessaging.instance;
//         fcmToken = await messaging.getToken(); // 🔥 FCM 토큰 새로 발급

//         if (fcmToken == null) {
//           Logger().e("❌ FCM 토큰 발급 실패");
//           return;
//         }

//         // 🔹 SharedPreferences에 FCM 토큰 저장
//         await prefs.setString('fcm_token', fcmToken);
//         Logger().i("✅ 새로운 FCM 토큰 저장 완료: $fcmToken");
//       }

//       // 🔹 서버에 알림 요청 전송
//       final response =
//           await apiClient.post('/notifications/send-approval', data: {
//         'user_id': userId,
//         'token': fcmToken, // 🔥 FCM 토큰 추가
//         'title': '승인을 기다려주세요',
//         'message': '멘토 경력이 등록되었습니다. 승인 절차를 기다려주세요.',
//         'type': 'career_approval',
//       });

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Logger().i("✅ 알림 전송 성공: ${response.data}");
//       } else {
//         Logger().e("❌ 알림 전송 실패: ${response.statusMessage}");
//       }
//     } catch (e) {
//       Logger().e("⛔ 알림 전송 중 오류 발생: $e");
//     }
//   }
//   // Future<void> sendApprovalNotification(String userId) async {
//   //   try {
//   //     final response =
//   //         await apiClient.post('/notifications/send-approval', data: {
//   //       'user_id': userId,
//   //       'title': '승인을 기다려주세요',
//   //       'message': '멘토 경력이 등록되었습니다. 승인 절차를 기다려주세요.',
//   //       'type': 'career_approval',
//   //     });

//   //     if (response.statusCode == 200 || response.statusCode == 201) {
//   //       Logger().i("✅ 알림 전송 성공: ${response.data}");
//   //     } else {
//   //       Logger().e("❌ 알림 전송 실패: ${response.statusMessage}");
//   //     }
//   //   } catch (e) {
//   //     Logger().e("⛔ 알림 전송 중 오류 발생: $e");
//   //   }
//   // }
//   // Future<bool> addMentorCareer({
//   //   // required String userId,
//   //   required List<Map<String, dynamic>> careers,
//   // }) async {
//   //   try {
//   //     final response = await apiClient.supabase
//   //         .from('mentor_career_path') // 📌 커리어 테이블에 저장
//   //         .insert(careers
//   //             .map((career) => {
//   //                   "user_id": userId,
//   //                   "company": career["company"],
//   //                   "position": career["position"],
//   //                   "years": career["years"],
//   //                 })
//   //             .toList());

//   //     return response.error == null;
//   //   } catch (e) {
//   //     print("❌ 멘토 커리어 등록 실패: $e");
//   //     return false;
//   //   }
//   // }

//   /// ✅ **멘토 프로필 업데이트**
//   Future<bool> updateMentorProfile({
//     required String userId,
//     required Map<String, dynamic> updates,
//   }) async {
//     try {
//       final response = await apiClient.patch('/mentors/update', data: {
//         'user_id': userId,
//         'updates': updates,
//       });

//       if (response.statusCode == 200) {
//         Logger().i("✅ 멘토 프로필 업데이트 성공: ${response.data}");
//         return true;
//       }
//       return false;
//     } catch (e) {
//       Logger().e("❌ 멘토 프로필 업데이트 실패: $e");
//       return false;
//     }
//   }

//   /// ✅ **닉네임 변경 (30일 제한 고려 가능)**
//   Future<bool> updateUserNickname({
//     required String userId,
//     required String newNickname,
//   }) async {
//     try {
//       final response = await apiClient.patch('/mentors/update-nickname', data: {
//         'user_id': userId,
//         'newNickname': newNickname,
//       });

//       if (response.statusCode == 200) {
//         Logger().i("✅ 닉네임 변경 성공: ${response.data}");
//         return true;
//       }
//       return false;
//     } catch (e) {
//       Logger().e("❌ 닉네임 변경 실패: $e");
//       return false;
//     }
//   }

//   /// ✅ **프로필 이미지 업데이트**
//   Future<bool> updateUserProfileImage({
//     required String userId,
//     required String imageUrl,
//   }) async {
//     try {
//       final response = await apiClient.patch('/mentors/update-image', data: {
//         'user_id': userId,
//         'imageUrl': imageUrl,
//       });

//       if (response.statusCode == 200) {
//         Logger().i("✅ 프로필 이미지 변경 성공");
//         return true;
//       }
//       return false;
//     } catch (e) {
//       Logger().e("❌ 프로필 이미지 변경 실패: $e");
//       return false;
//     }
//   }

//   /// ✅ **멘토 프로필 조회**
//   // Future<MentorModel?> getMentorProfile(String mentorId) async {
//   //   try {
//   //     final response = await apiClient.get('/mentors/$mentorId');

//   //     if (response.statusCode == 200) {
//   //       return MentorModel.fromJson(response.data);
//   //     } else {
//   //       throw Exception("멘토 프로필 조회 실패");
//   //     }
//   //   } catch (e) {
//   //     Logger().e("❌ 멘토 프로필 조회 실패: $e");
//   //     return null;
//   //   }
//   // }

//   /// ✅ **멘토 경력 추가**
//   // Future<bool> addMentorCareer({
//   //   required String userId,
//   //   required List<Map<String, dynamic>> careers,
//   // }) async {
//   //   try {
//   //     final response = await apiClient
//   //         .post('/mentors/$userId/careers', data: {'careers': careers});

//   //     if (response.statusCode == 200 || response.statusCode == 201) {
//   //       Logger().i("✅ 멘토 경력 등록 성공");
//   //       return true;
//   //     }
//   //     return false;
//   //   } catch (e) {
//   //     Logger().e("❌ 멘토 경력 등록 실패: $e");
//   //     return false;
//   //   }
//   // }

//   /// ✅ 멘토 리뷰 가져오기
//   Future<List<ReviewModel>> getMentorReviews(String mentorId) async {
//     final response =
//         await apiClient.get('/reviews', queryParams: {'mentor_id': mentorId});

//     if (response != null && response is List) {
//       return (response as List)
//           .map((json) => ReviewModel.fromJson(json))
//           .toList();
//     } else {
//       return [];
//     }
//   }
// }
