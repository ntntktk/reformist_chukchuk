class Bookmark {
  final int idx;
  final int mentorIdx;
  final int menteeIdx;
  final DateTime registerDate;

  Bookmark({
    required this.idx,
    required this.mentorIdx,
    required this.menteeIdx,
    required this.registerDate,
  });

  factory Bookmark.fromJson(Map<String, dynamic> json) => Bookmark(
        idx: json['idx'],
        mentorIdx: json['mentor_idx'],
        menteeIdx: json['mentee_idx'],
        registerDate: DateTime.parse(json['register_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'mentor_idx': mentorIdx,
        'mentee_idx': menteeIdx,
        'register_date': registerDate.toIso8601String(),
      };
}
