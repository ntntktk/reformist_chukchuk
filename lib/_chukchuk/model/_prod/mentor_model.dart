import 'package:lms_app/_chukchuk/model/_prod/member_model.dart';

// import 'member_simple_model.dart';

class Mentor {
  final int idx;
  final Member member;
  final String name;
  final String fileUrl;
  final String fileName;
  final String content;
  final String keyword1;
  final String keyword2;
  final String keyword3;
  final DateTime registerDate;

  Mentor({
    required this.idx,
    required this.member,
    required this.name,
    required this.fileUrl,
    required this.fileName,
    required this.content,
    required this.keyword1,
    required this.keyword2,
    required this.keyword3,
    required this.registerDate,
  });

  factory Mentor.fromJson(Map<String, dynamic> json) {
    return Mentor(
      idx: json['idx'],
      member: Member.fromJson(json['member']),
      name: json['name'] ?? '',
      fileUrl: json['fileUrl'] ?? '',
      fileName: json['fileName'] ?? '',
      content: json['content'] ?? '',
      keyword1: json['keyword1'] ?? '',
      keyword2: json['keyword2'] ?? '',
      keyword3: json['keyword3'] ?? '',
      registerDate: DateTime.parse(json['registerDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'member': member.toJson(),
      'name': name,
      'fileUrl': fileUrl,
      'fileName': fileName,
      'content': content,
      'keyword1': keyword1,
      'keyword2': keyword2,
      'keyword3': keyword3,
      'registerDate': registerDate.toIso8601String(),
    };
  }
}
