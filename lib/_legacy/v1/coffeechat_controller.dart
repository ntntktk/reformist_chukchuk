// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/coffeechat/coffeechat_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/coffeechat_history.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:logger/logger.dart';
// // import 'package:lms_app/models/coffeechat_session.dart';
// // import 'package:lms_app/services/coffeechat_service.dart';

// final coffeeChatControllerProvider = StateNotifierProvider<CoffeeChatController,
//     AsyncValue<Map<String, List<CoffeeChatSession>>>>((ref) {
//   final coffeeChatService = ref.watch(coffeeChatServiceProvider);
//   return CoffeeChatController(coffeeChatService);
// });

// // final coffeeChatControllerProvider =
// //     StateNotifierProvider<CoffeeChatController, AsyncValue<CoffeeChatSession?>>(
// //         (ref) {
// //   final coffeeChatService = ref.watch(coffeeChatServiceProvider);
// //   return CoffeeChatController(coffeeChatService);
// // });

// class CoffeeChatController
//     extends StateNotifier<AsyncValue<Map<String, List<CoffeeChatSession>>>> {
//   final CoffeeChatService coffeeChatService;

//   CoffeeChatController(this.coffeeChatService)
//       : super(const AsyncValue.loading());

//   /// **✅ 커피챗 세션 생성**
//   Future<CoffeeChatSession?> createChatSession(
//       int duration, String startTime) async {
//     try {
//       final session =
//           await coffeeChatService.createChatSession(duration, startTime);
//       Logger().i("✅ 커피챗 세션 생성 완료: ${session.id}");
//       return session;
//     } catch (e) {
//       Logger().e("❌ 커피챗 세션 생성 실패: $e");
//       return null;
//     }
//   }
//   // Future<CoffeeChatSession> createChatSession(
//   //     int duration, String startTime) async {
//   //   final response = await ApiClient().post('/coffeechat/create', data: {
//   //     'duration': duration,
//   //     'startTime': startTime,
//   //   });

//   //   return CoffeeChatSession.fromJson(response.data);
//   // }

//   /// **📌 커피챗 세션 생성**
//   // Future<void> createChatSession(int duration, String startTime) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final session =
//   //         await coffeeChatService.createChatSession(duration, startTime);
//   //     state = AsyncValue.data(session);
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ 특정 커피챗 세션 조회**
//   Future<void> getChatSession(String chatSessionId) async {
//     state = const AsyncValue.loading();
//     try {
//       final session = await coffeeChatService.getChatSession(chatSessionId);
//       state = AsyncValue.data({
//         'ongoing': [session],
//         'past': []
//       });
//     } catch (e) {
//       Logger().e("❌ 커피챗 세션 조회 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **📌 커피챗 세션 조회**
//   // Future<void> getChatSession(String chatSessionId) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final session = await coffeeChatService.getChatSession(chatSessionId);
//   //     state = AsyncValue.data(session);
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
//   Future<void> getUserChatSessions() async {
//     state = const AsyncValue.loading();
//     try {
//       final sessions = await coffeeChatService.getUserChatSessions();

//       final now = DateTime.now();
//       final ongoing = <CoffeeChatSession>[];
//       final past = <CoffeeChatSession>[];

//       for (var session in sessions) {
//         DateTime sessionTime = DateTime.parse(session.startTime);
//         if (sessionTime.isAfter(now)) {
//           ongoing.add(session);
//         } else {
//           past.add(session);
//         }
//       }

//       Logger().i("✅ 진행 중 커피챗: ${ongoing.length}, 지난 커피챗: ${past.length}");
//       state = AsyncValue.data({'ongoing': ongoing, 'past': past});
//     } catch (e) {
//       Logger().e("❌ 커피챗 내역 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
//   // Future<void> getUserChatHistory() async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final chatHistory = await coffeeChatService.getUserChatHistory();
//   //     state = AsyncValue.data(chatHistory);
//   //   } catch (e) {
//   //     Logger().e("❌ 커피챗 내역 가져오기 실패: $e");
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }
// }

// // class CoffeeChatController
// //     extends StateNotifier<AsyncValue<CoffeeChatSession?>> {
// //   final CoffeeChatService coffeeChatService;

// //   CoffeeChatController(this.coffeeChatService)
// //       : super(const AsyncValue.loading());
// //   Future<CoffeeChatSession> createChatSession(
// //       int duration, String startTime) async {
// //     final response = await ApiClient().post('/coffeechat/create', data: {
// //       'duration': duration,
// //       'startTime': startTime,
// //     });

// //     return CoffeeChatSession.fromJson(response.data);
// //   }

// //   /// **📌 커피챗 세션 생성**
// //   // Future<void> createChatSession(int duration, String startTime) async {
// //   //   state = const AsyncValue.loading();
// //   //   try {
// //   //     final session =
// //   //         await coffeeChatService.createChatSession(duration, startTime);
// //   //     state = AsyncValue.data(session);
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e, StackTrace.current);
// //   //   }
// //   // }

// //   /// **📌 커피챗 세션 조회**
// //   /// **✅ 커피챗 세션 조회 → CoffeeChatHistory로 변환**

// //   Future<void> getChatSession(String chatSessionId) async {
// //     state = const AsyncValue.loading();
// //     try {
// //       final session = await coffeeChatService.getChatSession(chatSessionId);
// //       state = AsyncValue.data(session);
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }

// //   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
// //   // Future<void> getUserChatHistory() async {
// //   //   state = const AsyncValue.loading();
// //   //   try {
// //   //     final chatHistory = await coffeeChatService.getUserChatHistory();
// //   //     state = AsyncValue.data(chatHistory);
// //   //   } catch (e) {
// //   //     Logger().e("❌ 커피챗 내역 가져오기 실패: $e");
// //   //     state = AsyncValue.error(e, StackTrace.current);
// //   //   }
// //   // }
// // }

// // class CoffeeChatController
// //     extends StateNotifier<AsyncValue<CoffeeChatHistory?>> {
// //   // extends StateNotifier<AsyncValue<CoffeeChatSession?>> {
// //   final CoffeeChatService coffeeChatService;

// //   CoffeeChatController(this.coffeeChatService)
// //       : super(const AsyncValue.loading());
// //   Future<CoffeeChatSession> createChatSession(
// //       int duration, String startTime) async {
// //     final response = await ApiClient().post('/coffeechat/create', data: {
// //       'duration': duration,
// //       'startTime': startTime,
// //     });

// //     return CoffeeChatSession.fromJson(response.data);
// //   }

// //   /// **📌 커피챗 세션 생성**
// //   // Future<void> createChatSession(int duration, String startTime) async {
// //   //   state = const AsyncValue.loading();
// //   //   try {
// //   //     final session =
// //   //         await coffeeChatService.createChatSession(duration, startTime);
// //   //     state = AsyncValue.data(session);
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e, StackTrace.current);
// //   //   }
// //   // }

// //   /// **📌 커피챗 세션 조회**
// //   /// **✅ 커피챗 세션 조회 → CoffeeChatHistory로 변환**
// //   Future<void> getChatSession(String chatSessionId) async {
// //     state = const AsyncValue.loading();
// //     try {
// //       final session = await coffeeChatService.getChatSession(chatSessionId);

// //       // ✅ 단일 세션을 CoffeeChatHistory로 변환하여 저장
// //       final chatHistory = CoffeeChatHistory(
// //         ongoing: [session], // 진행 중인 세션 리스트에 추가
// //         past: [], // 지난 세션은 비워둠
// //       );

// //       state = AsyncValue.data(chatHistory);
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }

// //   // Future<void> getChatSession(String chatSessionId) async {
// //   //   state = const AsyncValue.loading();
// //   //   try {
// //   //     final session = await coffeeChatService.getChatSession(chatSessionId);
// //   //     state = AsyncValue.data(session);
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e, StackTrace.current);
// //   //   }
// //   // }

// //   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
// //   Future<void> getUserChatHistory() async {
// //     state = const AsyncValue.loading();
// //     try {
// //       final chatHistory = await coffeeChatService.getUserChatHistory();
// //       state = AsyncValue.data(chatHistory);
// //     } catch (e) {
// //       Logger().e("❌ 커피챗 내역 가져오기 실패: $e");
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }
// // }
