class CoffeeChatSubject {
  final int idx;
  final int mentorIdx;
  final String content;
  final int orderNum;

  CoffeeChatSubject({
    required this.idx,
    required this.mentorIdx,
    required this.content,
    required this.orderNum,
  });

  factory CoffeeChatSubject.fromJson(Map<String, dynamic> json) =>
      CoffeeChatSubject(
        idx: json['idx'],
        mentorIdx: json['mentor_idx'],
        content: json['content'],
        orderNum: json['order_num'],
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'mentor_idx': mentorIdx,
        'content': content,
        'order_num': orderNum,
      };
}
