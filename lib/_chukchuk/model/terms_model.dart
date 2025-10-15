class Terms {
  final int idx;
  final String name;
  final String content;
  final String? url;
  final DateTime registerDate;
  final DateTime? modifyDate;

  Terms({
    required this.idx,
    required this.name,
    required this.content,
    this.url,
    required this.registerDate,
    this.modifyDate,
  });

  factory Terms.fromJson(Map<String, dynamic> json) => Terms(
        idx: json['idx'],
        name: json['name'],
        content: json['content'],
        url: json['url'],
        registerDate: DateTime.parse(json['register_date']),
        modifyDate: json['modify_date'] != null
            ? DateTime.parse(json['modify_date'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'name': name,
        'content': content,
        'url': url,
        'register_date': registerDate.toIso8601String(),
        'modify_date': modifyDate?.toIso8601String(),
      };
}
