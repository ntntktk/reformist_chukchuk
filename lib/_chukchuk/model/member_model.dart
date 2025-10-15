import 'package:lms_app/_chukchuk/model/mentee_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';

class Member {
  final int? idx;
  final String email;
  final String? password;
  final String name;
  final String? bankCode;
  final String? bankName;
  final String? personal;
  final String? socialType;
  final String? socialToken;
  final bool? isDelete;
  final bool? isAdmin;
  final String? registerDate;
  final String? modifyDate;
  final List<String>? roles; // ✅ 추가
  final Mentor? mentor;
  final Mentee? mentee;

  Member({
    this.idx,
    required this.email,
    this.password,
    required this.name,
    this.bankCode,
    this.bankName,
    this.personal,
    this.socialType,
    this.socialToken,
    this.isDelete,
    this.isAdmin,
    this.registerDate,
    this.modifyDate,
    this.roles, // ✅ 추가
    this.mentor,
    this.mentee,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      idx: json['idx'],
      email: json['email'],
      password: json['password'],
      name: json['name'],
      bankCode: json['bank_code'],
      bankName: json['bank_name'],
      personal: json['personal'],
      socialType: json['social_type'],
      socialToken: json['social_token'],
      isDelete: json['is_delete'],
      isAdmin: json['is_admin'],
      registerDate: json['register_date'],
      modifyDate: json['modify_date'],
      roles: (json['roles'] as List?)?.map((e) => e.toString()).toList(),
      mentor: json['mentor'] != null ? Mentor.fromJson(json['mentor']) : null,
      mentee: json['mentee'] != null ? Mentee.fromJson(json['mentee']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'email': email,
      'password': password,
      'name': name,
      'bank_code': bankCode,
      'bank_name': bankName,
      'personal': personal,
      'social_type': socialType,
      'social_token': socialToken,
      'is_delete': isDelete,
      'is_admin': isAdmin,
      'register_date': registerDate,
      'modify_date': modifyDate,
      'roles': roles,
    };
  }

  Member copyWith({
    int? idx,
    String? email,
    String? password,
    String? name,
    String? bankCode,
    String? bankName,
    String? personal,
    String? socialType,
    String? socialToken,
    bool? isDelete,
    bool? isAdmin,
    String? registerDate,
    String? modifyDate,
    List<String>? roles,
  }) {
    return Member(
      idx: idx ?? this.idx,
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      bankCode: bankCode ?? this.bankCode,
      bankName: bankName ?? this.bankName,
      personal: personal ?? this.personal,
      socialType: socialType ?? this.socialType,
      socialToken: socialToken ?? this.socialToken,
      isDelete: isDelete ?? this.isDelete,
      isAdmin: isAdmin ?? this.isAdmin,
      registerDate: registerDate ?? this.registerDate,
      modifyDate: modifyDate ?? this.modifyDate,
      roles: roles ?? this.roles,
    );
  }
}
