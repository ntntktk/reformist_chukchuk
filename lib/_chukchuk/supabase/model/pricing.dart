// class PricingModel {
//   final int id;
//   final int duration;
//   final int price;

//   PricingModel({required this.id, required this.duration, required this.price});

//   /// **✅ 사전질문 개수 계산 (시간에 따라 정해짐)**
//   int get allowedQuestions {
//     if (duration == 20) return 3;
//     if (duration == 30) return 5;
//     if (duration == 40) return 7;
//     return 0; // 기본값 (예외 처리)
//   }

//   factory PricingModel.fromJson(Map<String, dynamic> json) {
//     return PricingModel(
//       id: json['id'],
//       duration: json['duration'],
//       price: json['price'],
//     );
//   }
// }
