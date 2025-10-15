class DmRoom {
  final int idx;
  final int creatorIdx;
  final int joinIdx;
  final String? type;
  final DateTime registerDate;

  DmRoom({
    required this.idx,
    required this.creatorIdx,
    required this.joinIdx,
    this.type,
    required this.registerDate,
  });

  factory DmRoom.fromJson(Map<String, dynamic> json) => DmRoom(
        idx: json['idx'],
        creatorIdx: json['creator_idx'],
        joinIdx: json['join_idx'],
        type: json['type'],
        registerDate: DateTime.parse(json['register_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'creator_idx': creatorIdx,
        'join_idx': joinIdx,
        'type': type,
        'register_date': registerDate.toIso8601String(),
      };
}
