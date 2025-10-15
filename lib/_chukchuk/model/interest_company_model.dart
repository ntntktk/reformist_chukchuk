class InterestCompany {
  final int idx;
  final int menteeIdx;
  final String company;
  final DateTime registerDate;

  InterestCompany({
    required this.idx,
    required this.menteeIdx,
    required this.company,
    required this.registerDate,
  });

  factory InterestCompany.fromJson(Map<String, dynamic> json) =>
      InterestCompany(
        idx: json['idx'],
        menteeIdx: json['mentee_idx'],
        company: json['company'],
        registerDate: DateTime.parse(json['register_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'mentee_idx': menteeIdx,
        'company': company,
        'register_date': registerDate.toIso8601String(),
      };
}
