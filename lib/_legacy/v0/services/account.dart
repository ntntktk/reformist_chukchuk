// import 'package:lms_app/_data/_apis/account.dart';
// import 'package:lms_app/_models/account.dart';

// class AccountService {
//   final AccountApi _api;

//   AccountService(this._api);

//   Future<bool> deleteAccount(int idx) async {
//     final response = await _api.deleteAccount(idx);
//     return response.statusCode == 200;
//   }

//   Future<List<Account>> getAccounts(int celperIdx) async {
//     final response = await _api.getAccounts({'celperIdx': celperIdx});
//     if (response.statusCode == 200) {
//       // Parse response to Account objects
//       return []; // Replace with actual parsing logic
//     } else {
//       throw Exception('Failed to load accounts');
//     }
//   }

//   Future<Account> registerAccountByIdx(
//       int idx, Map<String, dynamic> data) async {
//     final response = await _api.registerAccountByIdx(idx, data);
//     if (response.statusCode == 200) {
//       // Parse response to Account object
//       return Account.fromJson(
//           response.data); // Replace with actual parsing logic
//     } else {
//       throw Exception('Failed to register account');
//     }
//   }

//   Future<bool> registerAccount(Map<String, dynamic> data) async {
//     final response = await _api.registerAccount(data);
//     return response.statusCode == 201;
//   }
// }

// // class AccountService {
// //   final AccountApi _accountApi;

// //   AccountService(this._accountApi);

// //   Future<List<dynamic>> fetchAccounts() async {
// //     final response = await _accountApi.getAccounts();
// //     return response.data;
// //   }

// //   Future<void> addAccount(Map<String, dynamic> accountData) async {
// //     await _accountApi.postAccount(accountData);
// //   }

// //   Future<void> removeAccount(int idx) async {
// //     await _accountApi.deleteAccount(idx);
// //   }

// //   Future<void> updateAccount(int idx, Map<String, dynamic> accountData) async {
// //     await _accountApi.updateAccount(idx, accountData);
// //   }
// // }
