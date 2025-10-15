import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';

class CoffeeChatReview {
  final int idx;
  final int coffeeChatRequestFormIdx;
  final int mentorIdx;
  final int menteeIdx;
  final String content;
  final double rating;
  final DateTime registerDate;

  // ✅ 연결된 객체들
  final Member? mentor;
  final Member? mentee;
  final CoffeeChatRequestForm? requestForm;

  CoffeeChatReview({
    required this.idx,
    required this.coffeeChatRequestFormIdx,
    required this.mentorIdx,
    required this.menteeIdx,
    required this.content,
    required this.rating,
    required this.registerDate,
    this.mentor,
    this.mentee,
    this.requestForm,
  });

  factory CoffeeChatReview.fromJson(Map<String, dynamic> json) =>
      CoffeeChatReview(
        idx: json['idx'],
        coffeeChatRequestFormIdx: json['coffee_chat_request_form_idx'],
        mentorIdx: json['mentor_idx'],
        menteeIdx: json['mentee_idx'],
        content: json['content'],
        rating: (json['rating'] as num).toDouble(),
        registerDate: DateTime.parse(json['register_date']),
        mentor: json['mentor'] != null ? Member.fromJson(json['mentor']) : null,
        mentee: json['mentee'] != null ? Member.fromJson(json['mentee']) : null,
        requestForm: json['request'] != null
            ? CoffeeChatRequestForm.fromJson(json['request'])
            : null,
      );
}

// class CoffeeChatReview {
//   final int idx;
//   final int coffeeChatRequestFormIdx;
//   final int mentorIdx;
//   final int menteeIdx;
//   final String content;
//   final double rating;
//   final DateTime registerDate;

//   CoffeeChatReview({
//     required this.idx,
//     required this.coffeeChatRequestFormIdx,
//     required this.mentorIdx,
//     required this.menteeIdx,
//     required this.content,
//     required this.rating,
//     required this.registerDate,
//   });

//   factory CoffeeChatReview.fromJson(Map<String, dynamic> json) =>
//       CoffeeChatReview(
//         idx: json['idx'],
//         coffeeChatRequestFormIdx: json['coffee_chat_request_form_idx'],
//         mentorIdx: json['mentor_idx'],
//         menteeIdx: json['mentee_idx'],
//         content: json['content'],
//         rating: (json['rating'] as num).toDouble(),
//         registerDate: DateTime.parse(json['register_date']),
//       );

//   Map<String, dynamic> toJson() => {
//         'idx': idx,
//         'coffee_chat_request_form_idx': coffeeChatRequestFormIdx,
//         'mentor_idx': mentorIdx,
//         'mentee_idx': menteeIdx,
//         'content': content,
//         'rating': rating,
//         'register_date': registerDate.toIso8601String(),
//       };
// }
