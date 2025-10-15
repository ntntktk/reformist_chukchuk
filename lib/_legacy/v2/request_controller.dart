// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/api/request/request_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/api/request/request_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/request.dart';
// // import 'package:lms_app/api/api_client.dart';
// // import 'package:lms_app/api/requests/requests_repository.dart';
// // import 'package:lms_app/api/requests/requests_service.dart';
// // import 'package:lms_app/models/request_model.dart';

// /// **✅ 요청 서비스 Provider**
// final requestsServiceProvider = Provider<RequestsService>((ref) {
//   final repository = RequestsRepository(apiClient: ApiClient());
//   return RequestsService(requestsRepository: repository);
// });

// /// **✅ 요청 컨트롤러 Provider**
// final requestsControllerProvider =
//     StateNotifierProvider<RequestsController, AsyncValue<List<RequestModel>>>(
//         (ref) {
//   final service = ref.watch(requestsServiceProvider);
//   return RequestsController(service);
// });

// /// ✅ 개별 요청 데이터 Provider (요청 작성 중)
// final requestFormProvider =
//     StateNotifierProvider<RequestFormController, RequestModel>(
//   (ref) => RequestFormController(),
// );

// class RequestFormController extends StateNotifier<RequestModel> {
//   RequestFormController() : super(RequestModel.empty()); // 초기 상태 설정

//   /// ✅ 요청 데이터 업데이트
//   void updateRequestData({
//     String? userId,
//     String? mentorId,
//     String? category,
//     String? details,
//     String? date,
//     String? time,
//     String? price,
//   }) {
//     state = RequestModel(
//       userId: userId ?? state.userId,
//       mentorId: mentorId ?? state.mentorId,
//       category: category ?? state.category,
//       details: details ?? state.details,
//       date: date ?? state.date,
//       time: time ?? state.time,
//       // price: price ?? state.price,
//     );
//   }
// }

// /// **📌 요청 컨트롤러**
// class RequestsController extends StateNotifier<AsyncValue<List<RequestModel>>> {
//   final RequestsService requestsService;

//   RequestsController(this.requestsService) : super(const AsyncValue.loading()) {
//     fetchRequests();
//   }

//   /// ✅ 커피챗 요청 데이터 업데이트
//   // void updateRequestData({
//   //   String? userId,
//   //   String? mentorId,
//   //   String? category,
//   //   String? details,
//   //   String? date,
//   //   String? time,
//   // }) {
//   //   state = state.copyWith(
//   //     userId: userId ?? state.userId,
//   //     mentorId: mentorId ?? state.mentorId,
//   //     category: category ?? state.category,
//   //     details: details ?? state.details,
//   //     date: date ?? state.date,
//   //     time: time ?? state.time,
//   //   );
//   // }

//   // /// ✅ 요청서 전송
//   // Future<bool> submitRequest() async {
//   //   if (state.userId == null || state.mentorId == null) {
//   //     return false;
//   //   }

//   //   return await requestsService.createRequest(
//   //     userId: state.userId!,
//   //     mentorId: state.mentorId!,
//   //     category: state.category ?? '',
//   //     details: state.details ?? '',
//   //   );
//   // }

//   /// ✅ 요청 목록 가져오기
//   /// /// ✅ 요청 목록 가져오기
//   Future<void> fetchRequests({String? status}) async {
//     try {
//       final requests = await requestsService.getRequests(status: status);
//       state = AsyncValue.data(requests);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
//   // Future<void> fetchRequests() async {
//   //   try {
//   //     final requests = await requestsService.getRequests();
//   //     state = AsyncValue.data(requests);
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// ✅ 요청 생성
//   /// ✅ 요청 생성
//   Future<void> createRequest({
//     required String userId,
//     required String mentorId, // ✅ mentorId 추가
//     required String category,
//     required String details,
//   }) async {
//     try {
//       final success = await requestsService.createRequest(
//         userId: userId,
//         mentorId: mentorId, // ✅ mentorId 전달
//         category: category,
//         details: details,
//       );

//       if (success) {
//         fetchRequests();
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   // Future<void> createRequest({
//   //   required String userId,
//   //   required String category,
//   //   required String details,
//   // }) async {
//   //   try {
//   //     final success = await requestsService.createRequest(
//   //       userId: userId,
//   //       category: category,
//   //       details: details,
//   //     );

//   //     if (success) {
//   //       fetchRequests();
//   //     }
//   //   } catch (e) {
//   //     state = AsyncValue.error(e, StackTrace.current);
//   //   }
//   // }

//   /// ✅ 특정 멘토의 요청 가져오기
//   Future<void> fetchRequestsByMentor(String mentorId, {String? status}) async {
//     try {
//       final requests =
//           await requestsService.getRequestsByMentor(mentorId, status: status);
//       state = AsyncValue.data(requests);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   /// ✅ 요청 상태 업데이트 (승인/거절)
//   Future<void> updateRequestStatus(String requestId, String status) async {
//     try {
//       final success =
//           await requestsService.updateRequestStatus(requestId, status);
//       if (success) {
//         fetchRequests();
//       }
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
// }
