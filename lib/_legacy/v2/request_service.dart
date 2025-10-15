// import 'package:lms_app/_chukchuk/supabase/api/request/request_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/model/request.dart';
// // import 'package:lms_app/api/requests/requests_repository.dart';
// // import 'package:lms_app/models/request_model.dart';

// class RequestsService {
//   final RequestsRepository requestsRepository;

//   RequestsService({required this.requestsRepository});

//   /// ✅ 요청서 생성
//   Future<bool> createRequest({
//     required String userId,
//     required String mentorId,
//     required String category,
//     required String details,
//   }) async {
//     return await requestsRepository.createRequest(
//       userId: userId,
//       mentorId: mentorId,
//       category: category,
//       details: details,
//     );
//   }

//   /// ✅ 모든 요청서 가져오기 (필터링 포함)
//   Future<List<RequestModel>> getRequests({String? status}) async {
//     return await requestsRepository.getRequests(status: status);
//   }

//   /// ✅ 특정 멘토의 요청서 가져오기
//   Future<List<RequestModel>> getRequestsByMentor(String mentorId,
//       {String? status}) async {
//     return await requestsRepository.getRequestsByMentor(mentorId,
//         status: status);
//   }

//   /// ✅ 요청 상태 업데이트
//   Future<bool> updateRequestStatus(String requestId, String status) async {
//     return await requestsRepository.updateRequestStatus(requestId, status);
//   }
// }

// // class RequestsService {
// //   final RequestsRepository requestsRepository;

// //   RequestsService({required this.requestsRepository});

// //   /// ✅ 요청서 생성
// //   Future<bool> createRequest({
// //     required String userId,
// //     required String category,
// //     required String details,
// //   }) async {
// //     return await requestsRepository.createRequest(
// //       userId: userId,
// //       category: category,
// //       details: details,
// //     );
// //   }

// //   /// ✅ 모든 요청서 가져오기
// //   Future<List<RequestModel>> getRequests() async {
// //     return await requestsRepository.getRequests();
// //   }

// //   /// ✅ 특정 요청서 가져오기
// //   Future<RequestModel?> getRequestById(String requestId) async {
// //     return await requestsRepository.getRequestById(requestId);
// //   }
// // }
