import 'dart:convert';

/// **✅ 매칭 모델 (CoffeeChat & ChewingChat)**
class MatchingModel {
  final String id;
  final String menteeId;
  final String? mentorId; // `null`일 경우 멘티 간 매칭 (ChewingChat)
  final DateTime requestedTime;
  final String status;
  final DateTime createdAt;

  MatchingModel({
    required this.id,
    required this.menteeId,
    this.mentorId,
    required this.requestedTime,
    required this.status,
    required this.createdAt,
  });

  /// **📌 JSON -> MatchingModel 변환**
  factory MatchingModel.fromJson(Map<String, dynamic> json) {
    return MatchingModel(
      id: json['id'] as String,
      menteeId: json['mentee_id'] as String,
      mentorId: json['mentor_id'] as String?,
      requestedTime: DateTime.parse(json['requested_time']),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  /// **📌 MatchingModel -> JSON 변환**
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mentee_id': menteeId,
      'mentor_id': mentorId,
      'requested_time': requestedTime.toIso8601String(),
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// **📌 JSON 리스트 -> MatchingModel 리스트 변환**
  static List<MatchingModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => MatchingModel.fromJson(json)).toList();
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}
