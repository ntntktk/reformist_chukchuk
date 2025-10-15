// import 'coffeechat_session.dart';

// /// **📌 커피챗 히스토리 모델 (진행 중 & 지난 커피챗)**
// class CoffeeChatHistory {
//   final List<CoffeeChatSession> ongoing;
//   final List<CoffeeChatSession> past;

//   CoffeeChatHistory({required this.ongoing, required this.past});

//   factory CoffeeChatHistory.fromJson(Map<String, dynamic> json) {
//     return CoffeeChatHistory(
//       ongoing: (json['ongoing'] as List)
//           .map((e) => CoffeeChatSession.fromJson(e))
//           .toList(),
//       past: (json['past'] as List)
//           .map((e) => CoffeeChatSession.fromJson(e))
//           .toList(),
//     );
//   }
// }
