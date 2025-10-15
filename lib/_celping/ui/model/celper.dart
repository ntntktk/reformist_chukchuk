class Celper {
  final int idx;
  final String email;
  final String name;
  final String profileName;
  final String profileDetail;
  final String volunteerId;
  final String socialType;
  final bool alarm;
  final bool publicCelper;
  final bool advertise;
  final DateTime registerDate;
  final DateTime modifyDate;
  final List<String> roles;
  final List<Address> address;
  final List<CelperFile> celperFiles;
  final ActivityTime? activityTime;
  final List<SubActivityFieldSimpleResponseDto> celperSubActivities;
  final List<LargeActivityFieldSimpleResponseDto> celperLargeActivities;
  final int reviewTotalCount;
  final int reviewCount;
  final int reviewScore;
  final int suggestionCount;
  final int followerCount;
  final int followCount;
  final int pointBalance;
  final int alarmCount;
  final int requestCount;

  Celper({
    required this.idx,
    required this.email,
    required this.name,
    required this.profileName,
    required this.profileDetail,
    required this.volunteerId,
    required this.socialType,
    required this.alarm,
    required this.publicCelper,
    required this.advertise,
    required this.registerDate,
    required this.modifyDate,
    required this.roles,
    required this.address,
    required this.celperFiles,
    this.activityTime,
    required this.celperSubActivities,
    required this.celperLargeActivities,
    required this.reviewTotalCount,
    required this.reviewCount,
    required this.reviewScore,
    required this.suggestionCount,
    required this.followerCount,
    required this.followCount,
    required this.pointBalance,
    required this.alarmCount,
    required this.requestCount,
  });

  factory Celper.fromJson(Map<String, dynamic> json) {
    return Celper(
      idx: json['idx'],
      email: json['email'],
      name: json['name'],
      profileName: json['profileName'],
      profileDetail: json['profileDetail'],
      volunteerId: json['volunteerId'],
      socialType: json['socialType'],
      alarm: json['alarm'],
      publicCelper: json['publicCelper'],
      advertise: json['advertise'],
      registerDate: DateTime.parse(json['registerDate']),
      modifyDate: DateTime.parse(json['modifyDate']),
      roles: List<String>.from(json['roles']),
      address: (json['address'] as List)
          .map((item) => Address.fromJson(item))
          .toList(),
      celperFiles: (json['celperFiles'] as List)
          .map((item) => CelperFile.fromJson(item))
          .toList(),
      activityTime: json['activityTime'] != null
          ? ActivityTime.fromJson(json['activityTime'])
          : null,
      celperSubActivities: (json['celperSubActivities'] as List)
          .map((item) => SubActivityFieldSimpleResponseDto.fromJson(item))
          .toList(),
      celperLargeActivities: (json['celperLargeActivities'] as List)
          .map((item) => LargeActivityFieldSimpleResponseDto.fromJson(item))
          .toList(),
      reviewTotalCount: json['reviewTotalCount'],
      reviewCount: json['reviewCount'],
      reviewScore: json['reviewScore'],
      suggestionCount: json['suggestionCount'],
      followerCount: json['followerCount'],
      followCount: json['followCount'],
      pointBalance: json['pointBalance'],
      alarmCount: json['alarmCount'],
      requestCount: json['requestCount'],
    );
  }
}

class Address {
  final int idx;
  final String address;
  final bool certification;
  final double lat;
  final double lon;
  final int priority;

  Address({
    required this.idx,
    required this.address,
    required this.certification,
    required this.lat,
    required this.lon,
    required this.priority,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      idx: json['idx'],
      address: json['address'],
      certification: json['certification'],
      lat: json['lat'],
      lon: json['lon'],
      priority: json['priority'],
    );
  }
}

class CelperFile {
  final int idx;
  final String url;
  final String name;

  CelperFile({
    required this.idx,
    required this.url,
    required this.name,
  });

  factory CelperFile.fromJson(Map<String, dynamic> json) {
    return CelperFile(
      idx: json['idx'],
      url: json['url'],
      name: json['name'],
    );
  }
}

class ActivityTime {
  final int idx;
  final String startHour;
  final String endHour;

  ActivityTime({
    required this.idx,
    required this.startHour,
    required this.endHour,
  });

  factory ActivityTime.fromJson(Map<String, dynamic> json) {
    return ActivityTime(
      idx: json['idx'],
      startHour: json['startHour'],
      endHour: json['endHour'],
    );
  }
}

class SubActivityFieldSimpleResponseDto {
  final int idx;
  final String content;
  final DateTime registerDate;

  SubActivityFieldSimpleResponseDto({
    required this.idx,
    required this.content,
    required this.registerDate,
  });

  factory SubActivityFieldSimpleResponseDto.fromJson(
      Map<String, dynamic> json) {
    return SubActivityFieldSimpleResponseDto(
      idx: json['idx'],
      content: json['content'],
      registerDate: DateTime.parse(json['registerDate']),
    );
  }
}

class LargeActivityFieldSimpleResponseDto {
  final int idx;
  final String content;
  final DateTime registerDate;

  LargeActivityFieldSimpleResponseDto({
    required this.idx,
    required this.content,
    required this.registerDate,
  });

  factory LargeActivityFieldSimpleResponseDto.fromJson(
      Map<String, dynamic> json) {
    return LargeActivityFieldSimpleResponseDto(
      idx: json['idx'],
      content: json['content'],
      registerDate: DateTime.parse(json['registerDate']),
    );
  }
}
