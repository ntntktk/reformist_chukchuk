class Member {
  final int idx;
  final String id;
  final String password;
  final String name;
  final String accountNumber;
  final String bankCode;
  final String bankName;
  final String personal;
  final String socialType;
  final String socialCode;
  final String fcmToken;
  final bool isDelete;
  final bool alarm;
  final DateTime? deleteDate;
  final DateTime? modifyDate;
  final DateTime registerDate;

  Member({
    required this.idx,
    required this.id,
    required this.password,
    required this.name,
    required this.accountNumber,
    required this.bankCode,
    required this.bankName,
    required this.personal,
    required this.socialType,
    required this.socialCode,
    required this.fcmToken,
    required this.isDelete,
    required this.alarm,
    this.deleteDate,
    this.modifyDate,
    required this.registerDate,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      idx: json['idx'],
      id: json['id'] ?? '',
      password: json['password'] ?? '',
      name: json['name'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      bankCode: json['bankCode'] ?? '',
      bankName: json['bankName'] ?? '',
      personal: json['personal'] ?? '',
      socialType: json['socialType'] ?? '',
      socialCode: json['socialCode'] ?? '',
      fcmToken: json['fcmToken'] ?? '',
      isDelete: json['isDelete'] ?? false,
      alarm: json['alarm'] ?? false,
      deleteDate: json['deleteDate'] != null
          ? DateTime.tryParse(json['deleteDate'])
          : null,
      modifyDate: json['modifyDate'] != null
          ? DateTime.tryParse(json['modifyDate'])
          : null,
      registerDate: DateTime.parse(json['registerDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'id': id,
      'password': password,
      'name': name,
      'accountNumber': accountNumber,
      'bankCode': bankCode,
      'bankName': bankName,
      'personal': personal,
      'socialType': socialType,
      'socialCode': socialCode,
      'fcmToken': fcmToken,
      'isDelete': isDelete,
      'alarm': alarm,
      'deleteDate': deleteDate?.toIso8601String(),
      'modifyDate': modifyDate?.toIso8601String(),
      'registerDate': registerDate.toIso8601String(),
    };
  }
}
