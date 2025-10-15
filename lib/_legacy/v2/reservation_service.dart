// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/api/reservation/reservation_repository.dart';
// import 'package:lms_app/_chukchuk/supabase/model/coffeechat_match.dart';

// /// **📌 커피챗 서비스 프로바이더**
// final reservationServiceProvider = Provider<ReservationService>((ref) {
//   final reservationRepository = ReservationRepository(apiClient: ApiClient());
//   return ReservationService(reservationRepository: reservationRepository);
// });

// class ReservationService {
//   final ReservationRepository reservationRepository;

//   ReservationService({required this.reservationRepository});

//   Future<String> requestMatch(
//       String menteeId, String mentorId, String requestedTime) {
//     return reservationRepository.requestMatch(
//         menteeId, mentorId, requestedTime);
//   }

//   Future<void> acceptMatch(String matchId) {
//     return reservationRepository.acceptMatch(matchId);
//   }

//   Future<void> rejectMatch(String matchId) {
//     return reservationRepository.rejectMatch(matchId);
//   }

//   Future<List<CoffeeChatMatch>> getAvailableSlots(String mentorId) {
//     return reservationRepository.getAvailableSlots(mentorId);
//   }

//   Future<List<CoffeeChatMatch>> getPendingMatches() {
//     return reservationRepository.getPendingMatches();
//   }
// }
