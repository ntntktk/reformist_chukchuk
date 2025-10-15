class CoffeeChatReceipt {
  final int idx;
  final int coffeeChatRequestFormIdx;
  final String type;
  final int price;
  final DateTime registerDate;

  CoffeeChatReceipt({
    required this.idx,
    required this.coffeeChatRequestFormIdx,
    required this.type,
    required this.price,
    required this.registerDate,
  });

  factory CoffeeChatReceipt.fromJson(Map<String, dynamic> json) =>
      CoffeeChatReceipt(
        idx: json['idx'],
        coffeeChatRequestFormIdx: json['coffee_chat_request_form_idx'],
        type: json['type'],
        price: json['price'],
        registerDate: DateTime.parse(json['register_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'coffee_chat_request_form_idx': coffeeChatRequestFormIdx,
        'type': type,
        'price': price,
        'register_date': registerDate.toIso8601String(),
      };

  /// ✅ price 기준 duration 반환
  int get duration {
    switch (price) {
      case 10000:
        return 20;
      case 15000:
        return 30;
      case 20000:
        return 40;
      default:
        return 0; // 예외 처리용
    }
  }

  /// ✅ price 기준 allowedQuestions 반환
  int get allowedQuestions {
    switch (price) {
      case 10000:
        return 3;
      case 15000:
        return 5;
      case 20000:
        return 7;
      default:
        return 0;
    }
  }
}

// class CoffeeChatReceipt {
//   final int idx;
//   final int coffeeChatRequestFormIdx;
//   final String type;
//   final int price;
//   final DateTime registerDate;

//   CoffeeChatReceipt({
//     required this.idx,
//     required this.coffeeChatRequestFormIdx,
//     required this.type,
//     required this.price,
//     required this.registerDate,
//   });

//   factory CoffeeChatReceipt.fromJson(Map<String, dynamic> json) =>
//       CoffeeChatReceipt(
//         idx: json['idx'],
//         coffeeChatRequestFormIdx: json['coffee_chat_request_form_idx'],
//         type: json['type'],
//         price: json['price'],
//         registerDate: DateTime.parse(json['register_date']),
//       );

//   Map<String, dynamic> toJson() => {
//         'idx': idx,
//         'coffee_chat_request_form_idx': coffeeChatRequestFormIdx,
//         'type': type,
//         'price': price,
//         'register_date': registerDate.toIso8601String(),
//       };
// }
