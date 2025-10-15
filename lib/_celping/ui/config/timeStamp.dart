import 'package:intl/intl.dart';

/// 현재 날짜 또는 시간을 문자열로 반환
/// [flag]: 'date'일 경우 날짜, 'time'일 경우 시간, 그 외에는 둘 다 반환
String getTodayDateToString(String flag) {
  final now = DateTime.now();
  final dateTemp = DateFormat('yyyy-MM-dd').format(now); // yyyy-MM-dd 형식
  final timeTemp = DateFormat('HH:mm:ss').format(now); // HH:mm:ss 형식

  if (flag == 'date') {
    return dateTemp; // 날짜 반환
  } else if (flag == 'time') {
    return timeTemp; // 시간 반환
  } else {
    return "$dateTemp T $timeTemp"; // 날짜와 시간 모두 반환
  }
}

/// 현재 시간을 '오전/오후 HH:mm' 형식의 문자열로 반환
String getSendChatTimeToString() {
  final now = DateTime.now();
  final hour = now.hour;
  final minute = now.minute.toString().padLeft(2, '0'); // 두 자리로 맞춤
  final period = hour > 12 ? '오후' : '오전'; // 오전/오후 계산
  final displayHour = hour > 12 ? hour - 12 : hour;

  return "$period $displayHour:$minute";
}

/// 상대방의 채팅 시간을 '오전/오후 HH:mm' 형식으로 변환
/// [date]: ISO 형식의 날짜 문자열
String getOppoChatTimeToString(String date) {
  final timeParts = date.split('T')[1].split(':');
  final hour = int.parse(timeParts[0]);
  final minute = timeParts[1];
  final period = hour > 12 ? '오후' : '오전';
  final displayHour = hour > 12 ? hour - 12 : hour;

  return "$period $displayHour:$minute";
}

/// 공백으로 구분된 날짜 문자열에서 '오전/오후 HH:mm' 형식으로 변환
/// [date]: 공백으로 구분된 날짜 문자열
String getOppoChatTimeToStringEmptySpace(String date) {
  final timeParts = date.split(' ')[1].split(':');
  final hour = int.parse(timeParts[0]);
  final minute = timeParts[1];
  final period = hour > 12 ? '오후' : '오전';
  final displayHour = hour > 12 ? hour - 12 : hour;

  return "$period $displayHour:$minute";
}

/// 입력된 시간과 현재 시간을 비교하여 몇 분 전, 몇 시간 전 등을 반환
/// [feedTime]: 'YYYY-MM-DD HH:mm:ss' 형식의 문자열
String getCalDateTime(String feedTime) {
  final inputTime = DateFormat('yyyy-MM-dd HH:mm:ss').parse(feedTime);
  final nowTime = DateTime.now();
  final diffMs = nowTime.difference(inputTime).inSeconds; // 초 단위 차이 계산

  if (diffMs < 60) {
    return '방금 전';
  } else if (diffMs < 3600) {
    return '${diffMs ~/ 60}분 전';
  } else if (diffMs < 86400) {
    return '${diffMs ~/ 3600}시간 전';
  } else {
    return feedTime.substring(0, 10); // YYYY-MM-DD 형식 반환
  }
}

/// 셀핑 모드에서 시작 시간과 현재 시간의 차이를 'MM:SS' 형식으로 반환
/// [feedTime]: 'YYYY-MM-DD HH:mm:ss' 형식의 시작 시간
/// [nowTime]: 현재 시간
// String getCalDateTimeCelpingMode(DateTime feedTime, DateTime nowTime) {
String getCalDateTimeCelpingMode(String feedTime, DateTime nowTime) {
  final inputTime =
      // feedTime;
      DateFormat('yyyy-MM-dd HH:mm:ss').parse(feedTime);
  // DateFormat('yyyy-MM-dd HH:mm:ss').parse(feedTime);
  final diffSeconds = nowTime.difference(inputTime).inSeconds; // 초 단위 차이 계산

  if (diffSeconds < 60) {
    return "00:${diffSeconds.toString().padLeft(2, '0')}";
  } else if (diffSeconds < 3600) {
    final minutes = (diffSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (diffSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  } else {
    return "";
  }
}

/// 제한 시간과 현재 시간을 비교하여 카운트다운 시간을 반환
/// [totalTime]: 총 제한 시간 ('MM:SS' 형식)
/// [nowTimeToNum]: 현재 시간 (초 단위)
String getCountDown(String totalTime, int nowTimeToNum) {
  final totalParts = totalTime.split(':');
  final totalSeconds =
      int.parse(totalParts[0]) * 60 + int.parse(totalParts[1]); // 총 초 계산

  final resultNum = totalSeconds - nowTimeToNum; // 남은 초 계산

  final minutes = (resultNum ~/ 60).toString().padLeft(2, '0');
  final seconds = (resultNum % 60).toString().padLeft(2, '0');
  return "$minutes:$seconds";
}

/// 초 단위를 'MM:SS' 형식으로 변환
Future<String> numToTime(int resultNum) async {
  final minutes = (resultNum ~/ 60).toString().padLeft(2, '0');
  final seconds = (resultNum % 60).toString().padLeft(2, '0');
  return "$minutes:$seconds";
}

/// 'MM:SS' 형식을 초 단위로 변환
Future<int> timeToNum(String time) async {
  final parts = time.split(':');
  return int.parse(parts[0]) * 60 + int.parse(parts[1]);
}

/// 셀핑 모드에서 제한 시간 대비 남은 시간을 반환
/// [limitTime]: 제한 시간 ('MM:SS' 형식)
/// [clickTime]: 시작 시간 ('YYYY-MM-DD HH:mm:ss' 형식)
/// [nowTime]: 현재 시간
Future<String> celpingModeCountDown(
    String limitTime, String clickTime, DateTime nowTime) async {
  final nowMinusClickTime =
      getCalDateTimeCelpingMode(clickTime, nowTime); // e.g., "00:10"
  final limitTimeToNum = await timeToNum(limitTime);
  final nowMinusClickTimeToNum = await timeToNum(nowMinusClickTime);

  final numRes = limitTimeToNum - nowMinusClickTimeToNum;
  return numRes > 0 ? await numToTime(numRes) : '00:00';
}

/// 셀핑 총 시간에서 제한 시간을 빼고 남은 시간을 반환
/// [celpingTotalTime]: 총 셀핑 시간 ('MM:SS' 형식)
/// [limitTime]: 제한 시간 ('MM:SS' 형식)
Future<String> celpingTotalMinusLimitTime(
    String celpingTotalTime, String limitTime) async {
  final totalTimeToNum = await timeToNum(celpingTotalTime);
  final limitTimeToNum = await timeToNum(limitTime);

  final tempDiff = totalTimeToNum > limitTimeToNum
      ? totalTimeToNum - limitTimeToNum
      : limitTimeToNum - totalTimeToNum;

  return await numToTime(tempDiff);
}
