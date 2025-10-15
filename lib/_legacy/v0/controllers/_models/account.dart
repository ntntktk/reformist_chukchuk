// class Account {
//   final int idx;
//   final String profileName;
//   final DateTime registerDate;

//   Account({
//     required this.idx,
//     required this.profileName,
//     required this.registerDate,
//   });

//   factory Account.fromJson(Map<String, dynamic> json) {
//     return Account(
//       idx: json['idx'] as int,
//       profileName: json['profileName'] as String,
//       registerDate: DateTime.parse(json['registerDate'] as String),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'idx': idx,
//       'profileName': profileName,
//       'registerDate': registerDate.toIso8601String(),
//     };
//   }

//   // List<Account>를 JSON 배열에서 변환
//   static List<Account> fromJsonList(List<dynamic> jsonList) {
//     return jsonList
//         .map((json) => Account.fromJson(json as Map<String, dynamic>))
//         .toList();
//   }
// }
