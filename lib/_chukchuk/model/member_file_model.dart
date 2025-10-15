class MemberFileDto {
  final int? idx;
  final int memberIdx;
  final String fileUrl;

  MemberFileDto({
    this.idx,
    required this.memberIdx,
    required this.fileUrl,
  });

  factory MemberFileDto.fromJson(Map<String, dynamic> json) {
    return MemberFileDto(
      idx: json['idx'],
      memberIdx: json['member_idx'],
      fileUrl: json['file_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idx': idx,
      'member_idx': memberIdx,
      'file_url': fileUrl,
    };
  }
}
