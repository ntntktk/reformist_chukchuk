class SocialLoginResponse {
  final String value;
  final Map<String, dynamic> additionalInformation;
  final RefreshToken refreshToken;
  final String tokenType;
  final bool expired;
  final int expiresIn;
  final List<String> scope;
  final DateTime expiration;

  SocialLoginResponse({
    required this.value,
    required this.additionalInformation,
    required this.refreshToken,
    required this.tokenType,
    required this.expired,
    required this.expiresIn,
    required this.scope,
    required this.expiration,
  });

  factory SocialLoginResponse.fromJson(Map<String, dynamic> json) {
    return SocialLoginResponse(
      value: json['value'] ?? '',
      additionalInformation:
          Map<String, dynamic>.from(json['additionalInformation'] ?? {}),
      refreshToken: RefreshToken.fromJson(json['refreshToken']),
      tokenType: json['tokenType'] ?? '',
      expired: json['expired'] ?? false,
      expiresIn: json['expiresIn'] ?? 0,
      scope: List<String>.from(json['scope'] ?? []),
      expiration: DateTime.parse(json['expiration']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'additionalInformation': additionalInformation,
      'refreshToken': refreshToken.toJson(),
      'tokenType': tokenType,
      'expired': expired,
      'expiresIn': expiresIn,
      'scope': scope,
      'expiration': expiration.toIso8601String(),
    };
  }
}

class RefreshToken {
  final String value;

  RefreshToken({required this.value});

  factory RefreshToken.fromJson(Map<String, dynamic> json) {
    return RefreshToken(value: json['value'] ?? '');
  }

  Map<String, dynamic> toJson() => {
        'value': value,
      };
}
