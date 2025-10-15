import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_detail_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_service.dart';
import 'package:lms_app/_chukchuk/supabase/model/coffeechat_session.dart';
import 'package:logger/logger.dart';

class MentorCoffeeChatState {
  final List<CoffeeChatRequestForm> pendingRequests; // 요청 대기 중인 커피챗
  final List<CoffeeChatDetail> ongoingSessions; // 진행 중 커피챗
  final List<CoffeeChatDetail> pastSessions; // 지난 커피챗

  MentorCoffeeChatState({
    required this.pendingRequests,
    required this.ongoingSessions,
    required this.pastSessions,
  });

  // ✅ 기본값을 가진 빈 상태 생성
  factory MentorCoffeeChatState.empty() {
    return MentorCoffeeChatState(
      pendingRequests: [],
      ongoingSessions: [],
      pastSessions: [],
    );
  }
}

final coffeeChatControllerProvider = StateNotifierProvider<CoffeeChatController,
    AsyncValue<MentorCoffeeChatState>>(
  (ref) {
    final coffeeChatService = ref.watch(coffeeChatServiceProvider);
    return CoffeeChatController(coffeeChatService);
  },
);

class CoffeeChatController
    extends StateNotifier<AsyncValue<MentorCoffeeChatState>> {
  final CoffeeChatService coffeeChatService;
  Timer? _timer;
  int _remainingTime = 600; // 기본 10분
  bool _isSessionActive = false;

  bool isMentorJoined = false;
  bool isMenteeJoined = false;
  DateTime? startTimeUtc; // ✅ 커피챗 시작 시간 저장

  CoffeeChatController(this.coffeeChatService)
      : super(const AsyncValue.loading());

  /// **✅ 커피챗 시작 시간 설정**
  void setChatStartTime(DateTime startTime) {
    startTimeUtc = startTime;
  }

  /// **✅ 멘토 입장 체크**
  void mentorJoined() {
    isMentorJoined = true;
    _checkStartChat();
  }

  /// **✅ 멘티 입장 체크**
  void menteeJoined() {
    isMenteeJoined = true;
    _checkStartChat();
  }

  /// **✅ 멘토 & 멘티 모두 입장했고, 시간이 되면 시작**
  void _checkStartChat() {
    if (isMentorJoined && isMenteeJoined && _isStartTimeReached()) {
      print("🎯 커피챗 시작!");
      startChatTimer();
    }
  }

  /// **✅ 현재 시간이 시작 시간 이상인지 확인**
  bool _isStartTimeReached() {
    if (startTimeUtc == null) return false;
    return DateTime.now().toUtc().isAfter(startTimeUtc!);
  }

  /// **✅ 멘토가 받은 커피챗 요청 조회**
  Future<void> getMentorChatRequests(int mentorIdx) async {
    state = const AsyncValue.loading();
    try {
      // ✅ 요청 목록 가져오기 (CoffeeChatRequestForm)
      final requests = await coffeeChatService.getMentorChatRequests(mentorIdx);

      // ✅ 확정된 커피챗 세션 가져오기 (CoffeeChatSession)
      final sessions = await coffeeChatService.getUserChatSessions(mentorIdx);

      final pendingRequests = <CoffeeChatRequestForm>[]; // 요청 대기 중
      final ongoingSessions = <CoffeeChatDetail>[]; // 진행 중 세션
      final pastSessions = <CoffeeChatDetail>[]; // 지난 세션

      final now = DateTime.now();

      // 🔹 요청 (Pending 상태만 저장)
      for (var request in requests) {
        if (request.status == "pending") {
          pendingRequests.add(request);
        }
      }

      // 🔹 세션 (진행 중 vs 지난 세션 분리)
      for (var session in sessions) {
        final start = session.form?.fixSchedule;
        if (start != null && start.isAfter(now)) {
          ongoingSessions.add(session);
        } else {
          pastSessions.add(session);
        }
      }

      state = AsyncValue.data(MentorCoffeeChatState(
        pendingRequests: pendingRequests,
        ongoingSessions: ongoingSessions,
        pastSessions: pastSessions,
      ));
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// **✅ 커피챗 요청 수락**
  Future<void> acceptCoffeeChatRequest(int requestIdx) async {
    try {
      await coffeeChatService.acceptCoffeeChatRequest(requestIdx);

      // ✅ 현재 멘토 ID 가져오기
      final mentorIdx = state.value?.pendingRequests.first.mentorIdx ?? 0;

      // ✅ 상태 업데이트
      getMentorChatRequests(mentorIdx);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// **✅ 커피챗 세션 생성**
  Future<CoffeeChatDetail?> createChatSession(
      int duration, String startTime, String channelId) async {
    try {
      final session = await coffeeChatService.createChatSession(
          duration, startTime, channelId);
      Logger().i("✅ 커피챗 세션 생성 완료: ${session.idx}");
      return session;
    } catch (e) {
      Logger().e("❌ 커피챗 세션 생성 실패: $e");
      return null;
    }
  }

  /// **✅ 특정 커피챗 세션 조회**
  /// ✅ `state` 직접 수정하지 않고 데이터만 반환하도록 변경
  Future<CoffeeChatDetail?> getChatSession(int chatSessionIdx) async {
    try {
      return await coffeeChatService.getChatSession(chatSessionIdx);
    } catch (e) {
      Logger().e("❌ 커피챗 세션 조회 실패: $e");
      return null;
    }
  }

  /// **✅ 진행 중 & 지난 커피챗 내역 가져오기**
  Future<void> getUserChatSessions(int userIdx) async {
    state = const AsyncValue.loading();
    try {
      final sessions = await coffeeChatService.getUserChatSessions(userIdx);

      final now = DateTime.now();
      final ongoing = <CoffeeChatDetail>[];
      final past = <CoffeeChatDetail>[];

      for (var session in sessions) {
        final sessionTime = session.form?.fixSchedule;

        if (sessionTime == null) {
          // 유효하지 않은 세션은 제외하거나 따로 처리
          continue;
        }

        if (sessionTime.isAfter(now)) {
          ongoing.add(session);
        } else {
          past.add(session);
        }
      }

      Logger().i("✅ 진행 중 커피챗: ${ongoing.length}, 지난 커피챗: ${past.length}");

      state = AsyncValue.data(MentorCoffeeChatState(
        pendingRequests: [], // 필요 시 따로 호출
        ongoingSessions: ongoing,
        pastSessions: past,
      ));
    } catch (e) {
      Logger().e("❌ 커피챗 내역 가져오기 실패: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// **✅ 커피챗 타이머 시작**
  void startChatTimer() {
    if (_isSessionActive) return; // 이미 타이머가 실행 중이면 중복 실행 방지

    _isSessionActive = true;
    _remainingTime = 600; // 10분 타이머

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime <= 0) {
        timer.cancel();
        endChatSession();
      } else {
        _remainingTime--;
        state = AsyncValue.data(MentorCoffeeChatState(
          pendingRequests: state.value?.pendingRequests ?? [],
          ongoingSessions: state.value?.ongoingSessions ?? [],
          pastSessions: state.value?.pastSessions ?? [],
        ));
      }
    });
  }

  /// **✅ 커피챗 세션 종료**
  void endChatSession() {
    if (_timer != null) {
      _timer!.cancel();
      _timer = null;
    }

    _isSessionActive = false;
    _remainingTime = 0;

    state = AsyncValue.data(MentorCoffeeChatState(
      pendingRequests: state.value?.pendingRequests ?? [],
      ongoingSessions: state.value?.ongoingSessions ?? [],
      pastSessions: state.value?.pastSessions ?? [],
    ));
  }

  /// **✅ 남은 시간 가져오기**
  int getRemainingTime() {
    return _remainingTime;
  }

  /// **✅ 세션이 활성화되었는지 확인**
  bool isSessionActive() {
    return _isSessionActive;
  }

  /// **✅ 현재 진행 중인 세션의 시작 시간(UTC) 반환**
  DateTime? getStartTime() {
    if (state.value?.ongoingSessions.isNotEmpty ?? false) {
      return state.value!.ongoingSessions.first.form?.fixSchedule;
    }
    return null;
  }
}
