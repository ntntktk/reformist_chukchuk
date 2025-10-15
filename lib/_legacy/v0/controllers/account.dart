// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_data/_apis/account.dart';
// import 'package:lms_app/_data/services/account.dart';
// import 'package:lms_app/_models/account.dart';
// import 'package:lms_app/_providers/user_providers.dart';

// final accountControllerProvider =
//     StateNotifierProvider<AccountController, List<Account>>((ref) {
//   final service = ref.watch(accountServiceProvider);
//   return AccountController(service);
// });

// class AccountController extends StateNotifier<List<Account>> {
//   final AccountService _service;

//   AccountController(this._service) : super([]);

//   Future<void> fetchAccounts(int celperIdx) async {
//     state = await _service.getAccounts(celperIdx);
//   }

//   Future<void> deleteAccount(int idx) async {
//     final success = await _service.deleteAccount(idx);
//     if (success) {
//       state = state.where((account) => account.idx != idx).toList();
//     }
//   }
// }

// // final accountControllerProvider =
// //     StateNotifierProvider<AccountController, List<dynamic>>((ref) {
// //   final accountService = ref.watch(accountServiceProvider);
// //   return AccountController(accountService);
// // });

// // class AccountController extends StateNotifier<List<dynamic>> {
// //   final AccountService _accountService;

// //   AccountController(this._accountService) : super([]);

// //   Future<void> loadAccounts() async {
// //     state = await _accountService.fetchAccounts();
// //   }

// //   Future<void> addAccount(Map<String, dynamic> accountData) async {
// //     await _accountService.addAccount(accountData);
// //     await loadAccounts();
// //   }

// //   Future<void> deleteAccount(int idx) async {
// //     await _accountService.removeAccount(idx);
// //     await loadAccounts();
// //   }

// //   Future<void> editAccount(int idx, Map<String, dynamic> accountData) async {
// //     await _accountService.updateAccount(idx, accountData);
// //     await loadAccounts();
// //   }
// // }

// // final accountServiceProvider = Provider<AccountService>((ref) {
// //   return AccountService(
// //     ref.watch(accountApiProvider),
// //   );
// // });
