class Coupon {
  final int idx;
  final String name;
  final int percent;
  final DateTime startDate;
  final DateTime endDate;

  Coupon({
    required this.idx,
    required this.name,
    required this.percent,
    required this.startDate,
    required this.endDate,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) => Coupon(
        idx: json['idx'],
        name: json['name'],
        percent: json['percent'],
        startDate: DateTime.parse(json['start_date']),
        endDate: DateTime.parse(json['end_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'name': name,
        'percent': percent,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate.toIso8601String(),
      };
}
