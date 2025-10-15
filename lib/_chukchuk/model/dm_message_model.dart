class DmMessage {
  final int idx;
  final int dmRoomIdx;
  final int senderIdx;
  final String content;
  final bool isRead;
  final DateTime registerDate;

  DmMessage({
    required this.idx,
    required this.dmRoomIdx,
    required this.senderIdx,
    required this.content,
    required this.isRead,
    required this.registerDate,
  });

  factory DmMessage.fromJson(Map<String, dynamic> json) => DmMessage(
        idx: json['idx'],
        dmRoomIdx: json['dm_room_idx'],
        senderIdx: json['sender_idx'],
        content: json['content'],
        isRead: json['is_read'],
        registerDate: DateTime.parse(json['register_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'dm_room_idx': dmRoomIdx,
        'sender_idx': senderIdx,
        'content': content,
        'is_read': isRead,
        'register_date': registerDate.toIso8601String(),
      };
}
