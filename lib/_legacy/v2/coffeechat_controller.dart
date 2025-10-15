// import 'dart:async';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
// import 'package:lms_app/_chukchuk/supabase/model/request.dart';
// import 'package:logger/logger.dart';

// class MentorCoffeeChatState {
//   final List<RequestModel> pendingRequests; // 요청 대기 중인 커피챗
//   final List<CoffeeChatSession> ongoingSessions; // 진행 중 커피챗
//   final List<CoffeeChatSession> pastSessions; // 지난 커피챗

//   MentorCoffeeChatState({
//     required this.pendingRequests,
//     required this.ongoingSessions,
//     required this.pastSessions,
//   });

//   // ✅ 기본값을 가진 빈 상태 생성
//   factory MentorCoffeeChatState.empty() {
//     return MentorCoffeeChatState(
//       pendingRequests: [],
//       ongoingSessions: [],
//       pastSessions: [],
//     );
//   }
// }

// final coffeeChatControllerProvider = StateNotifierProvider<CoffeeChatController,
//     AsyncValue<MentorCoffeeChatState>>(
//   (ref) {
//     final coffeeChatService = ref.watch(coffeeChatServiceProvider);
//     return CoffeeChatController(coffeeChatService);
//   },
// );

// // final coffeeChatControllerProvider = StateNotifierProvider<CoffeeChatController,
// //     AsyncValue<Map<String, List<CoffeeChatSession>>>>((ref) {
// //   final coffeeChatService = ref.watch(coffeeChatServiceProvider);
// //   return CoffeeChatController(coffeeChatService);
// // });

// class CoffeeChatController
//     extends StateNotifier<AsyncValue<MentorCoffeeChatState>> {
//   // extends StateNotifier<AsyncValue<Map<String, List<CoffeeChatSession>>>> {
//   final CoffeeChatService coffeeChatService;
//   Timer? _timer;
//   int _remainingTime = 600; // 기본 10분
//   bool _isSessionActive = false;

//   bool isMentorJoined = false;
//   bool isMenteeJoined = false;
//   DateTime? startTimeUtc; // ✅ 커피챗 시작 시간 저장

//   CoffeeChatController(this.coffeeChatService)
//       : super(const AsyncValue.loading());

//   /// **✅ 커피챗 시작 시간 설정**
//   void setChatStartTime(DateTime startTime) {
//     startTimeUtc = startTime;
//   }

//   /// **✅ 멘토 입장 체크**
//   void mentorJoined() {
//     isMentorJoined = true;
//     _checkStartChat();
//   }

//   /// **✅ 멘티 입장 체크**
//   void menteeJoined() {
//     isMenteeJoined = true;
//     _checkStartChat();
//   }

//   /// **✅ 멘토 & 멘티 모두 입장했고, 시간이 되면 시작**
//   void _checkStartChat() {
//     if (isMentorJoined && isMenteeJoined && _isStartTimeReached()) {
//       print("🎯 커피챗 시작!");
//       startChatTimer();
//     }
//   }

//   /// **✅ 현재 시간이 시작 시간 이상인지 확인**
//   bool _isStartTimeReached() {
//     if (startTimeUtc == null) return false;
//     return DateTime.now().toUtc().isAfter(startTimeUtc!);
//   }

//   /// **✅ 커피챗 세션 시작 (참여자 입장 & 시간 체크 후 실행)**
//   // void startChatTimer() {
//   //   // 기존 타이머 로직 유지
//   // }

//   /// **✅ 멘토가 받은 커피챗 요청 조회**
//   Future<void> getMentorChatRequests(String mentorId) async {
//     state = const AsyncValue.loading();
//     try {
//       // ✅ 요청 목록 가져오기 (RequestModel)
//       final requests = await coffeeChatService.getMentorChatRequests(mentorId);

//       // ✅ 확정된 커피챗 세션 가져오기 (CoffeeChatSession)
//       final sessions = await coffeeChatService.getUserChatSessions(mentorId);

//       final pendingRequests = <RequestModel>[]; // 요청 대기 중
//       final ongoingSessions = <CoffeeChatSession>[]; // 진행 중 세션
//       final pastSessions = <CoffeeChatSession>[]; // 지난 세션

//       final now = DateTime.now();

//       // 🔹 요청 (Pending 상태만 저장)
//       for (var request in requests) {
//         if (request.status == "pending") {
//           pendingRequests.add(request);
//         }
//       }

//       // 🔹 세션 (진행 중 vs 지난 세션 분리)
//       for (var session in sessions) {
//         // TODO: CC: Fix this
//         // if (true) {
//         if (DateTime.parse(session.startTime).isAfter(now)) {
//           ongoingSessions.add(session);
//           // Logger().i("✅ 진행 중 커피챗: ${session.id}");
//         } else {
//           pastSessions.add(session);
//         }
//       }

//       state = AsyncValue.data(MentorCoffeeChatState(
//         pendingRequests: pendingRequests,
//         ongoingSessions: ongoingSessions,
//         pastSessions: pastSessions,
//       ));
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   // Future<void> getMentorChatRequests(String mentorId) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final requests =
//   //         await coffeeChatService.getMentorChatRequests(mentorId); // ✅ 요청을 가져옴

//   //     final pendingRequests = <RequestModel>[]; // 🔹 요청 데이터 (pending)
//   //     final now = DateTime.now();

//   //     for (var request in requests) {
//   //       if (request.status == "pending") {
//   //         pendingRequests.add(request);
//   //       }
//   //     }

//   //     state = AsyncValue.data({
//   //       'pending': pendingRequests, // 🔹 요청 데이터만 포함
//   //     });
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   // Future<void> getMentorChatRequests(String mentorId) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final sessions = await coffeeChatService.getMentorChatRequests(mentorId);

//   //     final pending = <CoffeeChatSession>[];
//   //     final ongoing = <CoffeeChatSession>[];
//   //     final past = <CoffeeChatSession>[];

//   //     final now = DateTime.now();

//   //     for (var session in sessions) {
//   //       if (session.status == "pending") {
//   //         pending.add(session);
//   //       } else if (DateTime.parse(session.startTime).isAfter(now)) {
//   //         ongoing.add(session);
//   //       } else {
//   //         past.add(session);
//   //       }
//   //     }

//   //     state = AsyncValue.data({
//   //       'pending': pending,
//   //       'ongoing': ongoing,
//   //       'past': past,
//   //     });
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ 커피챗 요청 수락**
//   Future<void> acceptCoffeeChatRequest(String requestId) async {
//     try {
//       await coffeeChatService.acceptCoffeeChatRequest(requestId);

//       // ✅ 현재 멘토 ID 가져오기
//       final mentorId = state.value?.pendingRequests.first.mentorId ?? "";

//       // ✅ 상태 업데이트
//       getMentorChatRequests(mentorId);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
//   // Future<void> acceptCoffeeChatRequest(String chatSessionId) async {
//   //   try {
//   //     await coffeeChatService.acceptCoffeeChatRequest(chatSessionId);
//   //     getMentorChatRequests(state.value?['pending']?.first.mentorId ?? "");
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ 커피챗 세션 생성**
//   Future<CoffeeChatSession?> createChatSession(
//       int duration, String startTime, String channelId) async {
//     try {
//       final session = await coffeeChatService.createChatSession(
//           duration, startTime, channelId);
//       Logger().i("✅ 커피챗 세션 생성 완료: ${session.id}");
//       return session;
//     } catch (e) {
//       Logger().e("❌ 커피챗 세션 생성 실패: $e");
//       return null;
//     }
//   }

//   /// **✅ 특정 커피챗 세션 조회**
//   /// ✅ `state` 직접 수정하지 않고 데이터만 반환하도록 변경
//   Future<CoffeeChatSession?> getChatSession(String chatSessionId) async {
//     try {
//       return await coffeeChatService.getChatSession(chatSessionId);
//     } catch (e) {
//       Logger().e("❌ 커피챗 세션 조회 실패: $e");
//       return null;
//     }
//   }
//   // Future<CoffeeChatSession?> getChatSession(String chatSessionId) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final session = await coffeeChatService.getChatSession(chatSessionId);

//   //     state = AsyncValue.data(MentorCoffeeChatState(
//   //       pendingRequests: [], // ✅ 요청 없음
//   //       ongoingSessions: [session], // ✅ 조회한 세션을 진행 중으로 저장
//   //       pastSessions: [], // ✅ 지난 세션 없음
//   //     ));
//   //     return session;
//   //   } catch (e) {
//   //     Logger().e("❌ 커피챗 세션 조회 실패: $e");
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //     return null;
//   //   }
//   // }

//   // Future<void> getChatSession(String chatSessionId) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final session = await coffeeChatService.getChatSession(chatSessionId);
//   //     state = AsyncValue.data({
//   //       'ongoing': [session],
//   //       'past': []
//   //     });
//   //   } catch (e) {
//   //     Logger().e("❌ 커피챗 세션 조회 실패: $e");
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
//   Future<void> getUserChatSessions(String userId) async {
//     state = const AsyncValue.loading();
//     try {
//       final sessions = await coffeeChatService.getUserChatSessions(userId);

//       final now = DateTime.now();
//       final ongoing = <CoffeeChatSession>[];
//       final past = <CoffeeChatSession>[];

//       for (var session in sessions) {
//         DateTime sessionTime = DateTime.parse(session.startTime);
//         // TODO: CC: Fix this
//         if (true) {
//           // if (sessionTime.isAfter(now)) {
//           ongoing.add(session);
//         } else {
//           past.add(session);
//         }
//       }

//       Logger().i("✅ 진행 중 커피챗: ${ongoing.length}, 지난 커피챗: ${past.length}");

//       // ✅ MentorCoffeeChatState 객체를 사용하여 상태 업데이트
//       state = AsyncValue.data(MentorCoffeeChatState(
//         pendingRequests: [], // ✅ 요청 데이터 없음 (필요 시 추가 가능)
//         ongoingSessions: ongoing,
//         pastSessions: past,
//       ));
//     } catch (e) {
//       Logger().e("❌ 커피챗 내역 가져오기 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   // Future<void> getUserChatSessions(String userId) async {
//   //   state = const AsyncValue.loading();
//   //   try {
//   //     final sessions = await coffeeChatService.getUserChatSessions(userId);

//   //     final now = DateTime.now();
//   //     final ongoing = <CoffeeChatSession>[];
//   //     final past = <CoffeeChatSession>[];

//   //     for (var session in sessions) {
//   //       DateTime sessionTime = DateTime.parse(session.startTime);
//   //       if (sessionTime.isAfter(now)) {
//   //         ongoing.add(session);
//   //       } else {
//   //         past.add(session);
//   //       }
//   //     }

//   //     Logger().i("✅ 진행 중 커피챗: ${ongoing.length}, 지난 커피챗: ${past.length}");
//   //     state = AsyncValue.data({'ongoing': ongoing, 'past': past});
//   //   } catch (e) {
//   //     Logger().e("❌ 커피챗 내역 가져오기 실패: $e");
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// **✅ 커피챗 타이머 시작**
//   void startChatTimer() {
//     if (_isSessionActive) return; // 이미 타이머가 실행 중이면 중복 실행 방지

//     _isSessionActive = true;
//     _remainingTime = 600; // 10분 타이머

//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_remainingTime <= 0) {
//         timer.cancel();
//         endChatSession();
//       } else {
//         _remainingTime--;
//         state = AsyncValue.data(MentorCoffeeChatState(
//           pendingRequests: state.value?.pendingRequests ?? [],
//           ongoingSessions: state.value?.ongoingSessions ?? [],
//           pastSessions: state.value?.pastSessions ?? [],
//         ));
//       }
//     });
//   }

//   /// **✅ 커피챗 세션 종료**
//   void endChatSession() {
//     if (_timer != null) {
//       _timer!.cancel();
//       _timer = null;
//     }

//     _isSessionActive = false;
//     _remainingTime = 0;

//     state = AsyncValue.data(MentorCoffeeChatState(
//       pendingRequests: state.value?.pendingRequests ?? [],
//       ongoingSessions: state.value?.ongoingSessions ?? [],
//       pastSessions: state.value?.pastSessions ?? [],
//     ));
//   }

//   /// **✅ 남은 시간 가져오기**
//   int getRemainingTime() {
//     return _remainingTime;
//   }

//   /// **✅ 세션이 활성화되었는지 확인**
//   bool isSessionActive() {
//     return _isSessionActive;
//   }

//   /// **✅ 현재 진행 중인 세션의 시작 시간(UTC) 반환**
//   DateTime? getStartTime() {
//     if (state.value?.ongoingSessions.isNotEmpty ?? false) {
//       return DateTime.parse(state.value!.ongoingSessions.first.startTime);
//     }
//     return null;
//   }
// }
