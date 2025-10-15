class MemberRolesDto {
  final int? idx;
  final int memberIdx;
  final String roles;

  MemberRolesDto({
    this.idx,
    required this.memberIdx,
    required this.roles,
  });

  factory MemberRolesDto.fromJson(Map<String, dynamic> json) {
    return MemberRolesDto(
      idx: json['idx'],
      memberIdx: json['member_idx'],
      roles: json['roles'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'member_idx': memberIdx,
      'roles': roles,
    };
  }
}
