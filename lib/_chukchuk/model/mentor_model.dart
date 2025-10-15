import 'package:lms_app/_chukchuk/model/career_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_subject_model.dart';
import 'package:logger/logger.dart';

import 'member_model.dart'; // 반드시 import 필요

class Mentor {
  final int idx;
  final int memberIdx;
  final String name;
  final String? fileUrl;
  final String? intro;
  final String? keyword;
  final DateTime? registerDate;
  final List<Career>? careers;
  final int? bookmarkCount;
  final List<CoffeeChatSubject> subjects;

  /// ✅ 추가된 필드
  final Member? member;

  Mentor({
    required this.idx,
    required this.memberIdx,
    required this.name,
    this.fileUrl,
    this.intro,
    this.keyword,
    this.registerDate,
    this.careers,
    this.bookmarkCount,
    required this.subjects,
    this.member, // ✅
  });

  factory Mentor.fromJson(Map<String, dynamic> json) {
    Logger().i('Mentor.fromJson: $json');
    return Mentor(
      idx: json['idx'],
      memberIdx: json['memberIdx'],
      // ['member_idx'],
      name: json['name'] ?? '',
      fileUrl: json['fileUrl'] ?? '',
      // ['file_url'] ?? '',
      intro: json['intro'] ?? '',
      keyword: json['keyword'] ?? '',
      registerDate: json['registerDate'] != null
          // ['register_date'] != null
          ? DateTime.parse(
              json['registerDate'],
              // ['register_date'],
            )
          : null,
      careers:
          (json['careers'] as List?)?.map((e) => Career.fromJson(e)).toList(),
      bookmarkCount: json['bookmark_count'],
      subjects: json['subjects'] != null
          ? List<CoffeeChatSubject>.from(
              json['subjects'].map((e) => CoffeeChatSubject.fromJson(e)))
          : [],
      member: json['cc_member'] != null
          ? Member.fromJson(json['cc_member'])
          : null, // ✅ 여기
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'member_idx': memberIdx,
      'name': name,
      'file_url': fileUrl,
      'intro': intro,
      'keyword': keyword,
      'register_date': registerDate?.toIso8601String(),
      'careers': careers?.map((c) => c.toJson()).toList(),
      'bookmark_count': bookmarkCount,
      'subjects': subjects.map((e) => e.toJson()).toList(),
      'cc_member': member?.toJson(), // ✅ 직렬화 시 포함
    };
  }
}
