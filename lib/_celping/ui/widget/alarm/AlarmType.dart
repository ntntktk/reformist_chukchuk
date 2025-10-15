// 알람 타입 정의
enum AlarmType {
  FOLLOW, // 팔로우 알람
  REQUEST, // 요청 알람
  REVIEW, // 리뷰 알람
  MESSAGENOTE, // 쪽지 알람
}

// 알람 내용 정의
class AlarmContent {
  static const String FOLLOW = '팔로우 했습니다'; // 팔로우 알림 내용
  static const String REQUEST = '셀핑을 요청했습니다'; // 요청 알림 내용
  static const String REQUEST_CONFIRM = '셀핑을 수락했습니다'; // 요청 수락 알림 내용
  static const String DIRECT_REQUEST_CONFIRM = '다이렉트 셀핑을 요청했습니다'; // 다이렉트 요청
  static const String REQUEST_SUPPORT = '셀핑을 지원하셨습니다'; // 지원 알림 내용
  static const String REVIEW = '리뷰를 남겼습니다'; // 리뷰 알림 내용
  static const String MESSAGENOTE = '쪽지를 남겼습니다'; // 쪽지 알림 내용
}
