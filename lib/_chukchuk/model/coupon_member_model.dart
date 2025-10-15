class CouponMember {
  final int idx;
  final int couponIdx;
  final int memberIdx;
  final DateTime registerDate;

  CouponMember({
    required this.idx,
    required this.couponIdx,
    required this.memberIdx,
    required this.registerDate,
  });

  factory CouponMember.fromJson(Map<String, dynamic> json) => CouponMember(
        idx: json['idx'],
        couponIdx: json['coupon_idx'],
        memberIdx: json['member_idx'],
        registerDate: DateTime.parse(json['register_date']),
      );

  Map<String, dynamic> toJson() => {
        'idx': idx,
        'coupon_idx': couponIdx,
        'member_idx': memberIdx,
        'register_date': registerDate.toIso8601String(),
      };
}
