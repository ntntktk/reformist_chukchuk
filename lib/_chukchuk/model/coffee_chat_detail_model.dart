import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:logger/logger.dart';

class CoffeeChatDetail {
  final int idx;
  final int coffeeChatRequestFormIdx;
  final String type;
  final String content;
  final DateTime registerDate;
  final CoffeeChatRequestForm? form; // 추가된 필드

  CoffeeChatDetail({
    required this.idx,
    required this.coffeeChatRequestFormIdx,
    required this.type,
    required this.content,
    required this.registerDate,
    this.form,
  });

  factory CoffeeChatDetail.fromJson(Map<String, dynamic> json) {
    Logger().d(json);
    return CoffeeChatDetail(
      idx: json['idx'],
      coffeeChatRequestFormIdx: json['coffee_chat_request_form_idx'],
      type: json['type'],
      content: json['content'],
      registerDate: DateTime.parse(json['register_date']),
      form: json['cc_coffee_chat_request_form'] != null
          ? CoffeeChatRequestForm.fromJson(json['cc_coffee_chat_request_form'])
          : null,
    );
  }
}

// class CoffeeChatDetail {
//   final int idx;
//   final int coffeeChatRequestFormIdx;
//   final String type;
//   final String content;
//   final DateTime registerDate;

//   CoffeeChatDetail({
//     required this.idx,
//     required this.coffeeChatRequestFormIdx,
//     required this.type,
//     required this.content,
//     required this.registerDate,
//   });

//   factory CoffeeChatDetail.fromJson(Map<String, dynamic> json) =>
//       CoffeeChatDetail(
//         idx: json['idx'],
//         coffeeChatRequestFormIdx: json['coffee_chat_request_form_idx'],
//         type: json['type'],
//         content: json['content'],
//         registerDate: DateTime.parse(json['register_date']),
//       );

//   Map<String, dynamic> toJson() => {
//         'idx': idx,
//         'coffee_chat_request_form_idx': coffeeChatRequestFormIdx,
//         'type': type,
//         'content': content,
//         'register_date': registerDate.toIso8601String(),
//       };
// }
