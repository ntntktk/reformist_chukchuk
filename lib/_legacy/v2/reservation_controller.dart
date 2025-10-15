// import 'package:flutter/widgets.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/reservation/reservation_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_match.dart';
// // import 'package:lms_app/services/coffeechat_service.dart';
// // import 'package:lms_app/models/coffeechat_match.dart';
// import 'package:logger/logger.dart';

// /// **📌 커피챗 매칭 상태 프로바이더**
// final reservationControllerProvider = StateNotifierProvider<
//     ReservationController, AsyncValue<List<CoffeeChatMatch>>>((ref) {
//   final service = ref.watch(reservationServiceProvider);
//   return ReservationController(service);
// });

// /// **📌 커피챗 컨트롤러 (UI → 서비스)**
// class ReservationController
//     extends StateNotifier<AsyncValue<List<CoffeeChatMatch>>> {
//   final ReservationService reservationService;

//   ReservationController(this.reservationService)
//       : super(const AsyncValue.loading());

//   /// **✅ 멘티가 매칭 요청**
//   Future<void> requestMatch(
//       String menteeId, String mentorId, String requestedTime) async {
//     state = const AsyncValue.loading();
//     try {
//       final matchId = await reservationService.requestMatch(
//           menteeId, mentorId, requestedTime);
//       Logger().i("✅ 매칭 요청 성공: Match ID: $matchId");

//       // 매칭 목록 다시 불러오기
//       await getPendingMatches();
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 매칭 승인**
//   Future<void> acceptMatch(String matchId) async {
//     state = const AsyncValue.loading();
//     try {
//       await reservationService.acceptMatch(matchId);
//       Logger().i("✅ 매칭 승인 완료: Match ID: $matchId");

//       await getPendingMatches();
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 매칭 거절**
//   Future<void> rejectMatch(String matchId) async {
//     state = const AsyncValue.loading();
//     try {
//       await reservationService.rejectMatch(matchId);
//       Logger().i("✅ 매칭 거절 완료: Match ID: $matchId");

//       await getPendingMatches();
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 예약 가능한 슬롯 가져오기**
//   Future<void> getAvailableSlots(String mentorId) async {
//     state = const AsyncValue.loading();
//     try {
//       final slots = await reservationService.getAvailableSlots(mentorId);
//       state = AsyncValue.data(slots);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 대기 중인 매칭 리스트 가져오기**
//   Future<void> getPendingMatches() async {
//     state = const AsyncValue.loading();
//     try {
//       final matches = await reservationService.getPendingMatches();
//       state = AsyncValue.data(matches);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
// }
