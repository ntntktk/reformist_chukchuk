// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:logger/logger.dart';

// class FcmService {
//   final ApiClient apiClient;

//   FcmService({required this.apiClient});

//   /// ✅ **FCM 토큰 업데이트**
//   Future<bool> updateFcmToken(String userId, String fcmToken) async {
//     try {
//       final response = await apiClient.post('/fcm-token/update', data: {
//         'userId': userId,
//         'fcmToken': fcmToken,
//       });

//       Logger().i("✅ FCM 토큰 업데이트 성공: $response");
//       return response.statusCode == 200 || response.statusCode == 201;
//     } catch (e) {
//       Logger().e("❌ FCM 토큰 업데이트 실패: $e");
//       return false;
//     }
//   }
// }
