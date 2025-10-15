import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:lms_app/_chukchuk/supabase/api/request/request_repository.dart';
import 'package:lms_app/_chukchuk/supabase/api/request/request_service.dart';

/// **✅ 요청 서비스 Provider**
final requestsServiceProvider = Provider<RequestsService>((ref) {
  final repository = RequestsRepository(apiClient: ApiClient());
  return RequestsService(requestsRepository: repository);
});

/// **✅ 요청 컨트롤러 Provider**
final requestsControllerProvider = StateNotifierProvider<RequestsController,
    AsyncValue<List<CoffeeChatRequestForm>>>((ref) {
  final service = ref.watch(requestsServiceProvider);
  return RequestsController(service);
});

/// ✅ 개별 요청 데이터 Provider (요청 작성 중)
final requestFormProvider =
    StateNotifierProvider<RequestFormController, CoffeeChatRequestForm>(
  (ref) => RequestFormController(),
);

class RequestFormController extends StateNotifier<CoffeeChatRequestForm> {
  RequestFormController() : super(CoffeeChatRequestForm.empty()); // 초기 상태 설정

  void updateRequestData({
    int? userIdx,
    int? mentorIdx,
    String? category,
    String? details,
    String? date,
    String? time,
    String? price,
  }) {
    state = CoffeeChatRequestForm(
      idx: state.idx,
      mentorIdx: mentorIdx ?? state.mentorIdx,
      menteeIdx: userIdx ?? state.menteeIdx,
      // topic: category ?? state.topic,
      fixSchedule: state.fixSchedule,
      registerDate: state.registerDate,
      // status: state.status,
      // tempSchedule: state.tempSchedule,
      // changeSchedule: state.changeSchedule,
      isChangeSchedule: state.isChangeSchedule,
      isComplete: state.isComplete,
      modifyDate: DateTime.now(),
      deleteDate: state.deleteDate,
      price: price ?? state.price,
      progressTime: state.progressTime,
    );
  }

  /// ✅ 요청 데이터 업데이트
  // void updateRequestData({
  //   int? userIdx,
  //   int? mentorIdx,
  //   String? category,
  //   String? details,
  //   String? date,
  //   String? time,
  //   String? price,
  // }) {
  //   state = CoffeeChatRequestForm(
  //     userId: userIdx ?? state.userId,
  //     mentorId: mentorIdx ?? state.mentorId,
  //     category: category ?? state.category,
  //     details: details ?? state.details,
  //     date: date ?? state.date,
  //     time: time ?? state.time,
  //     // price: price ?? state.price,
  //   );
  // }
}

/// **📌 요청 컨트롤러**
class RequestsController
    extends StateNotifier<AsyncValue<List<CoffeeChatRequestForm>>> {
  final RequestsService requestsService;

  RequestsController(this.requestsService) : super(const AsyncValue.loading()) {
    fetchRequests();
  }

  /// ✅ 요청 목록 가져오기
  Future<void> fetchRequests({String? status}) async {
    try {
      final requests = await requestsService.getRequests(status: status);
      state = AsyncValue.data(requests);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// ✅ 요청 생성
  Future<void> createRequest({
    required int userIdx,
    required int mentorIdx, // ✅ mentorId 추가
    required String category,
    required String details,
  }) async {
    try {
      final success = await requestsService.createRequest(
        userIdx: userIdx,
        mentorIdx: mentorIdx, // ✅ mentorId 전달
        category: category,
        details: details,
      );

      if (success) {
        fetchRequests();
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// ✅ 특정 멘토의 요청 가져오기
  Future<void> fetchRequestsByMentor(String mentorId, {String? status}) async {
    try {
      final requests =
          await requestsService.getRequestsByMentor(mentorId, status: status);
      state = AsyncValue.data(requests);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// ✅ 요청 상태 업데이트 (승인/거절)
  Future<void> updateRequestStatus(String requestId, String status) async {
    try {
      final success =
          await requestsService.updateRequestStatus(requestId, status);
      if (success) {
        fetchRequests();
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
