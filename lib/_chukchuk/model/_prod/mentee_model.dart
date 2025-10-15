class Mentee {
  final int idx;
  final String name;
  final String fileUrl;
  final String fileName;
  final DateTime registerDate;

  Mentee({
    required this.idx,
    required this.name,
    required this.fileUrl,
    required this.fileName,
    required this.registerDate,
  });

  factory Mentee.fromJson(Map<String, dynamic> json) {
    return Mentee(
      idx: json['idx'],
      name: json['name'] ?? '',
      fileUrl: json['fileUrl'] ?? '',
      fileName: json['fileName'] ?? '',
      registerDate: DateTime.parse(json['registerDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'name': name,
      'fileUrl': fileUrl,
      'fileName': fileName,
      'registerDate': registerDate.toIso8601String(),
    };
  }
}
