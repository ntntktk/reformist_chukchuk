import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/alarm/alarm.dart';
import 'package:lms_app/_celping/data/celping/requestForm.dart';
import 'package:lms_app/_celping/data/review/review.dart';
import 'package:lms_app/_celping/ui/widget/celping/celpingChatBottomSheet/CelpingDoReview.dart';
// import 'package:your_app/services/celping_service.dart'; // CelpingService 가져오기
// import 'package:your_app/components/celping/celping_do_review.dart';

class CelpingSettingScreen extends StatefulWidget {
  // final Map<String, dynamic> routeParams;
  final dynamic requestFormOwner;
  final dynamic requestFormCelper;
  final dynamic requestForm;
  final DateTime celpingStartTime;
  final String celpingTime;
  final bool dmCelpyGive;
  final int choiceCelpy;
  final bool isCelpingModeStart;

  const CelpingSettingScreen({
    super.key,
    // required this.routeParams,
    required this.requestFormOwner,
    required this.requestFormCelper,
    required this.requestForm,
    required this.celpingStartTime,
    required this.celpingTime,
    required this.dmCelpyGive,
    required this.choiceCelpy,
    required this.isCelpingModeStart,
  });

  @override
  State<CelpingSettingScreen> createState() => _CelpingSettingScreenState();
}

class _CelpingSettingScreenState extends State<CelpingSettingScreen> {
  bool loading = true;
  bool first = true;
  bool sheetState = false;
  bool isOpen = false;
  int minusCelpy = 0;

  late final dynamic myInfo;
  late final dynamic oppoInfo;
  late final dynamic requestForm;
  late final String celpingStartTime;
  late String celpingTime;
  late final bool isDmCelpyGive;
  late final int choiceCelpy;
  late final int quickTime;
  late final bool isCelpingModeStart;
  List<dynamic> supportCelperList = [];

  @override
  void initState() {
    super.initState();
    final params =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    // widget.routeParams;
    myInfo = params['requestFormOwner']['idx'] == params['userInfo']['idx']
        ? params['userInfo']
        : params['requestFormOwner'];
    oppoInfo = params['requestFormCelper']['idx'] == params['userInfo']['idx']
        ? params['userInfo']
        : params['requestFormCelper'];
    requestForm = params['requestForm'];
    celpingStartTime = params['celpingStartTime'];
    celpingTime = params['celpingTime'];
    isDmCelpyGive = params['dmCelpyGive'];
    choiceCelpy = params['choiceCelpy'];
    quickTime = params['quickTime'];
    isCelpingModeStart = params['isCelpingModeStart'];

    _initializeData();
  }

  Future<void> _initializeData() async {
    // 지원 셀퍼 조회
    final response =
        await RequestFormService(apiClient: apiClient).getRequestFormSupport(
      size: 3,
      page: 0,
      sort: 'registerDate,desc',
      data: {'requestFormIdx': requestForm['idx']},
    );

    setState(() {
      supportCelperList = response?.data.where((item) {
        return item['celper']['idx'] != myInfo['idx'] &&
            item['celper']['idx'] != oppoInfo['idx'];
      }).toList();
    });

    // 차감 셀피 계산
    int tempCelpy = 0;
    final timeParts = celpingTime.split(':');
    int celpingMin = int.parse(timeParts[0]);
    int celpingSec = int.parse(timeParts[1]);

    if (requestForm['type'] == 'QUICK') {
      int totalSec = celpingMin * 60 + celpingSec;
      int quickTimeSec = quickTime * 60;

      if (totalSec > 0) {
        tempCelpy += choiceCelpy;
        if (totalSec > quickTimeSec) {
          tempCelpy += choiceCelpy;
        }
      }
    } else {
      if (isDmCelpyGive) {
        tempCelpy += 3;
      }
      if (isCelpingModeStart) {
        tempCelpy += choiceCelpy;
        tempCelpy += (celpingMin ~/ 10) * choiceCelpy;
      }
    }

    setState(() {
      minusCelpy = tempCelpy;
      loading = false;
    });
  }

  Future<void> _doReview() async {
    if (first) {
      setState(() {
        first = false;
        sheetState = true;
      });
    }
  }

  Future<void> _submitReview(String reviewMessage, int starValue) async {
    await ReviewService(apiClient: apiClient).postReview({
      'targetCelperIdx': oppoInfo['idx'],
      'celperIdx': myInfo['idx'],
      'content': reviewMessage,
      'score': starValue,
      'requestFormIdx': requestForm['idx'],
    });

    await AlarmService(apiClient: apiClient).sendAlarm({
      'alarmType': 'REVIEW',
      'title': '${myInfo['profileName']}님이',
      'content': '리뷰를 남겼습니다.',
      'celperIdx': myInfo['idx'],
      'requestFormIdx': requestForm['idx'],
      'targetCelperIdx': oppoInfo['idx'],
    });

    setState(() {
      sheetState = false;
      first = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('셀핑 설정'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // 요청자와 셀퍼 정보 표시
                  _buildMatchingInfo(),
                  // 가격 정보
                  _buildPriceInfo(),
                  // 차감 셀피 정보
                  _buildCelpingInfo(),
                  // 리뷰 작성 버튼
                  ElevatedButton(
                    onPressed: _doReview,
                    child: const Text('리뷰 남기기'),
                  ),
                  // 요청서 상세 보기
                  _buildRequestFormDetails(),
                ],
              ),
            ),
      bottomSheet: sheetState
          ? CelpingDoReview(
              to: 'UserAdminCallViewNew',
              btmSheetClose: _submitReview,
              onSubmit: _submitReview,
              oppoInfo: oppoInfo,
              closeSheet: () => setState(() => sheetState = false),
            )
          : null,
    );
  }

  Widget _buildMatchingInfo() {
    return Column(
      children: [
        ListTile(
          title: const Text('요청자'),
          subtitle: Text(myInfo['profileName']),
        ),
        ListTile(
          title: const Text('셀퍼'),
          subtitle: Text(oppoInfo['profileName']),
        ),
      ],
    );
  }

  Widget _buildPriceInfo() {
    return Column(
      children: [
        Text('가격 정보: ${choiceCelpy}CP / ${quickTime}분'),
        Text('차감 셀피: $minusCelpy CP'),
      ],
    );
  }

  Widget _buildCelpingInfo() {
    return Column(
      children: [
        Text('시작 시간: $celpingStartTime'),
        Text('셀핑 시간: $celpingTime'),
      ],
    );
  }

  Widget _buildRequestFormDetails() {
    return ExpansionTile(
      title: const Text('요청서 상세보기'),
      children: [
        Text('카테고리: ${requestForm['activityField']['content'] ?? '미정'}'),
        Text('상태: ${requestForm['isComplete'] ? '지원마감' : '지원가능'}'),
        Text('내용: ${requestForm['content']}'),
      ],
    );
  }
}
