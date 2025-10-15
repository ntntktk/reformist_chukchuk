class CoffeeChatRequestForm {
  final int idx;
  final int mentorIdx;
  final int menteeIdx;
  final String progressTime;
  final String price;
  final DateTime fixSchedule;
  final DateTime? tempSchedule1;
  final DateTime? tempSchedule2;
  final DateTime? tempSchedule3;
  final String? changeScheduleContent;
  final bool isChangeSchedule;
  final bool isAccept;
  final bool isDelete;
  final bool isComplete;
  final DateTime registerDate;
  final DateTime? modifyDate;
  final DateTime? deleteDate;

  CoffeeChatRequestForm({
    required this.idx,
    required this.mentorIdx,
    required this.menteeIdx,
    required this.progressTime,
    required this.price,
    required this.fixSchedule,
    this.tempSchedule1,
    this.tempSchedule2,
    this.tempSchedule3,
    this.changeScheduleContent,
    this.isChangeSchedule = false,
    this.isAccept = false,
    this.isDelete = false,
    this.isComplete = false,
    required this.registerDate,
    this.modifyDate,
    this.deleteDate,
  });
  factory CoffeeChatRequestForm.empty() {
    return CoffeeChatRequestForm(
      idx: 0,
      mentorIdx: 0,
      menteeIdx: 0,
      progressTime: '',
      price: '',
      fixSchedule: DateTime.now(),
      registerDate: DateTime.now(),
      isChangeSchedule: false,
      isAccept: false,
      isDelete: false,
      isComplete: false,
    );
  }

  factory CoffeeChatRequestForm.fromJson(Map<String, dynamic> json) =>
      CoffeeChatRequestForm(
        idx: json['idx'],
        mentorIdx: json['mentor_idx'],
        menteeIdx: json['mentee_idx'],
        progressTime: json['progress_time'] ?? '',
        price: json['price'] ?? '',
        fixSchedule: DateTime.parse(json['fix_schedule']),
        tempSchedule1: json['temp_schedule1'] != null
            ? DateTime.parse(json['temp_schedule1'])
            : null,
        tempSchedule2: json['temp_schedule2'] != null
            ? DateTime.parse(json['temp_schedule2'])
            : null,
        tempSchedule3: json['temp_schedule3'] != null
            ? DateTime.parse(json['temp_schedule3'])
            : null,
        changeScheduleContent: json['chanage_schedule_content'],
        isChangeSchedule: json['is_chanage_schedule'] == 1,
        isAccept: json['is_accept'] == 1,
        isDelete: json['is_delete'] == 1,
        isComplete: json['is_complete'] == 1,
        registerDate: DateTime.parse(json['register_date']),
        modifyDate: json['modify_date'] != null
            ? DateTime.parse(json['modify_date'])
            : null,
        deleteDate: json['delete_date'] != null
            ? DateTime.parse(json['delete_date'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'mentor_idx': mentorIdx,
        'mentee_idx': menteeIdx,
        'progress_time': progressTime,
        'price': price,
        'fix_schedule': fixSchedule.toIso8601String(),
        'temp_schedule1': tempSchedule1?.toIso8601String(),
        'temp_schedule2': tempSchedule2?.toIso8601String(),
        'temp_schedule3': tempSchedule3?.toIso8601String(),
        'chanage_schedule_content': changeScheduleContent,
        'is_chanage_schedule': isChangeSchedule ? 1 : 0,
        'is_accept': isAccept ? 1 : 0,
        'is_delete': isDelete ? 1 : 0,
        'is_complete': isComplete ? 1 : 0,
        'register_date': registerDate.toIso8601String(),
        'modify_date': modifyDate?.toIso8601String(),
        'delete_date': deleteDate?.toIso8601String(),
      };
}

extension CoffeeChatRequestFormExtension on CoffeeChatRequestForm {
  /// ✅ price 기준 duration 반환
  int get duration {
    switch (price) {
      case '10000':
        return 20;
      case '15000':
        return 30;
      case '20000':
        return 40;
      default:
        return 0;
    }
  }

  /// ✅ price 기준 allowedQuestions 반환
  int get allowedQuestions {
    switch (price) {
      case '10000':
        return 3;
      case '15000':
        return 5;
      case '20000':
        return 7;
      default:
        return 0;
    }
  }

  /// ✅ 상태 조합 기반 status 반환
  String get status {
    if (isDelete) return 'cancelled';
    if (isComplete) return 'completed';
    if (isChangeSchedule && !isAccept) return 'reschedule_requested';
    if (isAccept) return 'accepted';
    return 'pending';
  }
}

// class CoffeeChatRequestForm {
//   final int idx;
//   final int mentorIdx;
//   final int menteeIdx;
//   final String topic;
//   final String? status;
//   final DateTime fixSchedule;
//   final DateTime? tempSchedule;
//   final DateTime? changeSchedule;
//   final bool isChangeSchedule;
//   final bool isComplete;
//   final DateTime registerDate;
//   final DateTime? modifyDate;
//   final DateTime? deleteDate;

//   CoffeeChatRequestForm({
//     required this.idx,
//     required this.mentorIdx,
//     required this.menteeIdx,
//     required this.topic,
//     this.status,
//     required this.fixSchedule,
//     this.tempSchedule,
//     this.changeSchedule,
//     this.isChangeSchedule = false,
//     this.isComplete = false,
//     required this.registerDate,
//     this.modifyDate,
//     this.deleteDate,
//   });

//   factory CoffeeChatRequestForm.empty() {
//     return CoffeeChatRequestForm(
//       idx: 0,
//       mentorIdx: 0,
//       menteeIdx: 0,
//       topic: '',
//       fixSchedule: DateTime.now(),
//       registerDate: DateTime.now(),
//       status: null,
//       tempSchedule: null,
//       changeSchedule: null,
//       isChangeSchedule: false,
//       isComplete: false,
//       modifyDate: null,
//       deleteDate: null,
//     );
//   }

//   CoffeeChatRequestForm copyWith({
//     int? idx,
//     int? mentorIdx,
//     int? menteeIdx,
//     String? topic,
//     String? status,
//     DateTime? fixSchedule,
//     DateTime? tempSchedule,
//     DateTime? changeSchedule,
//     bool? isChangeSchedule,
//     bool? isComplete,
//     DateTime? registerDate,
//     DateTime? modifyDate,
//     DateTime? deleteDate,
//   }) {
//     return CoffeeChatRequestForm(
//       idx: idx ?? this.idx,
//       mentorIdx: mentorIdx ?? this.mentorIdx,
//       menteeIdx: menteeIdx ?? this.menteeIdx,
//       topic: topic ?? this.topic,
//       status: status ?? this.status,
//       fixSchedule: fixSchedule ?? this.fixSchedule,
//       tempSchedule: tempSchedule ?? this.tempSchedule,
//       changeSchedule: changeSchedule ?? this.changeSchedule,
//       isChangeSchedule: isChangeSchedule ?? this.isChangeSchedule,
//       isComplete: isComplete ?? this.isComplete,
//       registerDate: registerDate ?? this.registerDate,
//       modifyDate: modifyDate ?? this.modifyDate,
//       deleteDate: deleteDate ?? this.deleteDate,
//     );
//   }

//   factory CoffeeChatRequestForm.fromJson(Map<String, dynamic> json) =>
//       CoffeeChatRequestForm(
//         idx: json['idx'],
//         mentorIdx: json['mentor_idx'],
//         menteeIdx: json['mentee_idx'],
//         topic: json['topic'],
//         status: json['status'],
//         fixSchedule: DateTime.parse(json['fix_schedule']),
//         tempSchedule: json['temp_schedule'] != null
//             ? DateTime.parse(json['temp_schedule'])
//             : null,
//         changeSchedule: json['change_schedule'] != null
//             ? DateTime.parse(json['change_schedule'])
//             : null,
//         isChangeSchedule: json['is_change_schedule'] ?? false,
//         isComplete: json['is_complete'] ?? false,
//         registerDate: DateTime.parse(json['register_date']),
//         modifyDate: json['modify_date'] != null
//             ? DateTime.parse(json['modify_date'])
//             : null,
//         deleteDate: json['delete_date'] != null
//             ? DateTime.parse(json['delete_date'])
//             : null,
//       );

//   Map<String, dynamic> toJson() => {
//         'idx': idx,
//         'mentor_idx': mentorIdx,
//         'mentee_idx': menteeIdx,
//         'topic': topic,
//         'status': status,
//         'fix_schedule': fixSchedule.toIso8601String(),
//         'temp_schedule': tempSchedule?.toIso8601String(),
//         'change_schedule': changeSchedule?.toIso8601String(),
//         'is_change_schedule': isChangeSchedule,
//         'is_complete': isComplete,
//         'register_date': registerDate.toIso8601String(),
//         'modify_date': modifyDate?.toIso8601String(),
//         'delete_date': deleteDate?.toIso8601String(),
//       };
// }
