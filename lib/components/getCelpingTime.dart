import 'package:flutter/material.dart';

/// 셀핑 시간을 계산하는 함수
/// [startTime]: 시작 시간 (형식: 'YYYY-MM-DD HH:mm:ss')
/// [endTime]: 종료 시간 (형식: 'YYYY-MM-DD HH:mm:ss')
/// 반환: 셀핑 시간(분)과 차감 셀피
Map<String, int> getCelpingTime(String startTime, String endTime) {
  int startHour = int.parse(startTime.split(" ")[1].split(":")[0]);
  int startMinute = int.parse(startTime.split(" ")[1].split(":")[1]);
  int endHour = int.parse(endTime.split(" ")[1].split(":")[0]);
  int endMinute = int.parse(endTime.split(" ")[1].split(":")[1]);
  int startSecond = int.parse(startTime.split(" ")[1].split(":")[2]);
  int endSecond = int.parse(endTime.split(" ")[1].split(":")[2]);

  int hourDiff = (endHour - startHour) * 60;
  int minuteDiff = endMinute - startMinute;

  int celpingMin = hourDiff + minuteDiff;
  int deductionCelpy;

  if (startSecond != endSecond) {
    deductionCelpy = (celpingMin + 1) * 3;
  } else {
    deductionCelpy = celpingMin * 3;
  }

  return {'celpingMin': celpingMin, 'deductionCelpy': deductionCelpy};
}

/// 셀핑 종료 시간을 계산하는 함수
/// [startTime]: 시작 시간 (형식: 'YYYY-MM-DD HH:mm:ss')
/// [celpingTime]: 셀핑 시간 (형식: 'MM:ss')
/// 반환: 종료 시간 (형식: 'YYYY-MM-DD HH:mm:ss')
Future<String> getEndTime(DateTime startTime, String celpingTime) async {
// Future<String> getEndTime(DateTime startTime, DateTime celpingTime) async {
// Future<String> getEndTime(String startTime, String celpingTime) async {
  String date = startTime.toIso8601String().split('T')[0];
  // startTime.split(" ")[0];
  int startHour = int.parse(
    startTime.toIso8601String().split('T')[1].split(":")[0],
    // startTime.split(" ")[1].split(":")[0],
  );
  int startMinute = int.parse(
    startTime.toIso8601String().split('T')[1].split(":")[1],
    // startTime.split(" ")[1].split(":")[1],
  );
  int startSecond = int.parse(
    startTime.toIso8601String().split('T')[1].split(":")[2],
    // startTime.split(" ")[1].split(":")[2],
  );
  int celpingMinutes = int.parse(
    // celpingTime.toIso8601String().split('T')[1].split(":")[0],
    celpingTime.split(":")[0],
  );
  int celpingSeconds = int.parse(
    // celpingTime.toIso8601String().split('T')[1].split(":")[1],
    celpingTime.split(":")[1],
  );

  int endMinute = startMinute + celpingMinutes;
  int endSecond = startSecond + celpingSeconds;

  if (endSecond >= 60) {
    endSecond -= 60;
    endMinute += 1;
  }

  if (endMinute >= 60) {
    endMinute -= 60;
    startHour += 1;
  }

  if (startHour >= 24) {
    startHour -= 24;
    DateTime today = DateTime.parse(date);
    date = today.add(Duration(days: 1)).toIso8601String().split('T')[0];
  }

  String formattedHour = startHour.toString().padLeft(2, '0');
  String formattedMinute = endMinute.toString().padLeft(2, '0');
  String formattedSecond = endSecond.toString().padLeft(2, '0');

  return "$date $formattedHour:$formattedMinute:$formattedSecond";
}

/// 셀핑 시간에 따른 차감 셀피를 계산하는 함수
/// [celpingTime]: 셀핑 시간 (형식: 'MM:ss')
/// 반환: 차감 셀피
int getDeductionCelpy(String celpingTime) {
  int minutes = int.parse(celpingTime.split(":")[0]);
  int seconds = int.parse(celpingTime.split(":")[1]);

  int deductionCelpy = minutes * 3;
  if (seconds > 0) {
    deductionCelpy += 3;
  }
  return deductionCelpy;
}

/// 셀피 잔액과 현재 시간으로 셀핑 가능 여부를 확인하는 함수
/// [celpy]: 보유 셀피
/// [nowTime]: 현재 시간 (형식: 'MM:ss')
/// [isViewAlert]: 알림 표시 여부
/// 반환: 셀핑 가능 여부와 알림 표시 여부
Map<String, dynamic> timeCelpyCheck(BuildContext context,
    {required int celpy, required String nowTime, required bool isViewAlert}) {
  int possibleMinutes = (celpy / 3).floor();
  int nowMinute = int.parse(nowTime.split(":")[0]);
  int nowSecond = int.parse(nowTime.split(":")[1]);

  if (nowSecond > 0) {
    nowMinute += 1;
  }

  bool lowCelpyAlert = false;
  bool possibleCelping = true;

  if (!isViewAlert && (possibleMinutes - 1) == nowMinute) {
    lowCelpyAlert = true;
    showDialog(
      context: context,
      // navigatorKey.currentContext!,
      builder: (context) => AlertDialog(
        title: Text('알림'),
        content: Text('보유 셀피가 부족합니다.\n1분 뒤 종료됩니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('확인'),
          ),
        ],
      ),
    );
  }

  if (isViewAlert && possibleMinutes == nowMinute) {
    possibleCelping = false;
  }

  return {'lowCelpyAlert': lowCelpyAlert, 'possibleCelping': possibleCelping};
}
