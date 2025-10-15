// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_data/_apis/account.dart';
// import 'package:lms_app/_data/_base/api.dart';
// import 'package:lms_app/_data/services/account.dart';
// import 'package:lms_app/_data/user/user_repository.dart';
// import 'package:lms_app/_data/user/user_service.dart';
// // import 'package:lms_app/api/api_client.dart';
// // import 'package:lms_app/features/user/data/user_repository.dart';
// // import 'package:lms_app/features/user/domain/user_service.dart';

// // API Client Provider
// final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

// // // Repository Provider
// // final userRepositoryProvider = Provider((ref) {
// //   final apiClient = ref.watch(apiClientProvider);
// //   return UserRepository(apiClient);
// // });

// // // Service Provider
// // final userServiceProvider = Provider((ref) {
// //   final repository = ref.watch(userRepositoryProvider);
// //   return UserService(repository);
// // });

// final accountServiceProvider = Provider((ref) {
//   final accountApi = ref.watch(accountApiProvider);
//   return AccountService(accountApi);
// });

// // final messageServiceProvider = Provider((ref) {
// //   final messageApi = ref.watch(messageApiProvider);
// //   return MessageService(messageApi);
// // });

// // final celperServiceProvider = Provider((ref) {
// //   final celperApi = ref.watch(celperApiProvider);
// //   return CelperService(celperApi);
// // });

// // final alarmServiceProvider = Provider((ref) {
// //   final alarmApi = ref.watch(alarmApiProvider);
// //   return AlarmService(alarmApi);
// // });
