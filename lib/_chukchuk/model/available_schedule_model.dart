class AvailableSchedule {
  final int idx;
  final int mentorIdx;
  final String name;
  final String startTime;
  final String endTime;

  AvailableSchedule({
    required this.idx,
    required this.mentorIdx,
    required this.name,
    required this.startTime,
    required this.endTime,
  });

  factory AvailableSchedule.fromJson(Map<String, dynamic> json) =>
      AvailableSchedule(
        idx: json['idx'],
        mentorIdx: json['mentor_idx'],
        name: json['name'],
        startTime: json['start_time'],
        endTime: json['end_time'],
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'mentor_idx': mentorIdx,
        'name': name,
        'start_time': startTime,
        'end_time': endTime,
      };
}
