import 'dart:convert';

class SlotModel {
  final String id;
  final String expertId;
  final DateTime date;
  final String startTime;
  final String endTime;
  final bool isBooked;

  SlotModel({
    required this.id,
    required this.expertId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.isBooked,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: json['id'],
      expertId: json['expert_id'],
      date: DateTime.parse(json['date']),
      startTime: json['start_time'],
      endTime: json['end_time'],
      isBooked: json['is_booked'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "expert_id": expertId,
      "date": date.toIso8601String(),
      "start_time": startTime,
      "end_time": endTime,
      "is_booked": isBooked,
    };
  }
}
