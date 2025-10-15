class Career {
  final int idx;
  final int mentorIdx;
  final String name;
  final String? email;
  final DateTime? startDate;
  final DateTime? endDate;
  final int? order;

  Career({
    required this.idx,
    required this.mentorIdx,
    required this.name,
    this.email,
    this.startDate,
    this.endDate,
    this.order,
  });

  factory Career.fromJson(Map<String, dynamic> json) {
    return Career(
      idx: json['idx'],
      mentorIdx: json['mentor_idx'],
      name: json['name'],
      email: json['email'],
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'])
          : null,
      endDate:
          json['end_date'] != null ? DateTime.parse(json['end_date']) : null,
      order: json['emp_order'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'mentor_idx': mentorIdx,
      'name': name,
      'email': email,
      'start_date': startDate?.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'emp_order': order,
    };
  }
}

// class Career {
//   final int idx;
//   final int mentorIdx;
//   final String company;
//   final String? email;
//   final DateTime startDate;
//   final DateTime? endDate;
//   final bool isCurrent;
//   final int? experience;
//   final int? orderNum;

//   Career({
//     required this.idx,
//     required this.mentorIdx,
//     required this.company,
//     this.email,
//     required this.startDate,
//     this.endDate,
//     this.isCurrent = false,
//     this.experience,
//     this.orderNum,
//   });

//   factory Career.fromJson(Map<String, dynamic> json) {
//     return Career(
//       idx: json['idx'],
//       mentorIdx: json['mentor_idx'],
//       company: json['company'],
//       email: json['email'],
//       startDate: DateTime.parse(json['start_date']),
//       endDate:
//           json['end_date'] != null ? DateTime.parse(json['end_date']) : null,
//       isCurrent: json['is_current'] ?? false,
//       experience: json['experience'],
//       orderNum: json['order_num'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'idx': idx,
//       'mentor_idx': mentorIdx,
//       'company': company,
//       'email': email,
//       'start_date': startDate.toIso8601String(),
//       'end_date': endDate?.toIso8601String(),
//       'is_current': isCurrent,
//       'experience': experience,
//       'order_num': orderNum,
//     };
//   }
// }
