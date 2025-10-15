class InterestJob {
  final int idx;
  final int menteeIdx;
  final String content;
  final DateTime registerDate;

  InterestJob({
    required this.idx,
    required this.menteeIdx,
    required this.content,
    required this.registerDate,
  });

  factory InterestJob.fromJson(Map<String, dynamic> json) => InterestJob(
        idx: json['idx'],
        menteeIdx: json['mentee_idx'],
        content: json['content'],
        registerDate: DateTime.parse(json['register_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'mentee_idx': menteeIdx,
        'content': content,
        'register_date': registerDate.toIso8601String(),
      };
}
