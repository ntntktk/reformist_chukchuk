import 'package:lms_app/_chukchuk/model/member_model.dart';

class Mentee {
  final int idx;
  final int memberIdx;
  final String name;
  final String? fileUrl;
  final String? fileName;
  final DateTime registerDate;

  /// ✅ 추가된 필드
  final Member? member;

  Mentee({
    required this.idx,
    required this.memberIdx,
    required this.name,
    this.fileUrl,
    this.fileName,
    required this.registerDate,
    this.member, // ✅
  });

  factory Mentee.fromJson(Map<String, dynamic> json) {
    return Mentee(
      idx: json['idx'],
      memberIdx: json['memberIdx'],
      name: json['name'],
      fileUrl: json['fileUrl'],
      fileName: json['fileName'],
      registerDate: DateTime.parse(json['registerDate']),
      member: json['member'] != null
          ? Member.fromJson(json['member'])
          : null, // ✅ 추가
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'memberIdx': memberIdx,
      'name': name,
      'fileUrl': fileUrl,
      'fileName': fileName,
      'registerDate': registerDate.toIso8601String(),
      'member': member?.toJson(), // ✅ 추가
    };
  }
}
