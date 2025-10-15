class Keyword {
  final int idx;
  final int mentorIdx;
  final String content;
  final int? orderNum;

  Keyword({
    required this.idx,
    required this.mentorIdx,
    required this.content,
    this.orderNum,
  });

  factory Keyword.fromJson(Map<String, dynamic> json) => Keyword(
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
