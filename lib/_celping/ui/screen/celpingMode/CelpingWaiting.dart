import 'package:flutter/material.dart';
import 'dart:async';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/agora/agora.dart';
import 'package:lms_app/_celping/data/directMessage/directMessage.dart';

class CelpingWaiting extends StatefulWidget {
  @override
  _CelpingWaitingState createState() => _CelpingWaitingState();
}

class _CelpingWaitingState extends State<CelpingWaiting> {
  // 타이머 관련 변수
  bool loading = true;
  String time = "00:00";
  int min = 0;
  int sec = 0;
  Timer? timer;

  // 아고라 관련 변수
  final String appId = "f1f52b45e17a4cbd9ea59e83779cc001";
  late dynamic engineRef; // 아고라 엔진 레퍼런스 (초기화 필요)

  Map<String, dynamic> userInfo = {}; // 사용자 정보
  late Map<String, dynamic> selectCelperInfo; // 상대방 정보
  late Map<String, dynamic> requestForm; // 요청 폼
  late String from;
  late dynamic celpy;
  late dynamic celpingModeSet;

  List<int> peerIds = []; // 접속 사용자 ID 리스트
  bool joinSucceed = false; // 채널 입장 성공 여부
  bool celpingWaiting = true; // 대기 상태

  String? tokenG, channelNameG; // 토큰 및 채널 이름
  int? roomIdxG; // 방 ID
  int messageId = 1; // 메시지 ID
  String celpingStartTime = ""; // 셀핑 시작 시간

  dynamic addOppoChatDto; // 상대방 채팅 정보
  bool receiveCelpingEnd = false; // 완료 팝업 표시 여부
  bool receiveEnd = false; // 셀핑 자동 종료 제한

  String oppoVideoViewVisible = "videoOn"; // 상대방 비디오 상태

  // 상대방이 셀핑 모드 종료하지 않고 나갔을 경우
  bool userJoin = true;
  int userJoinNum = 0;
  bool oppoLeave = false;

  // 새로 추가된 상태 변수
  int? roomIdx;
  Map<String, dynamic>? requestFormOwner;
  Map<String, dynamic>? requestFormCelper;
  String? channelName;
  bool celpingStart = false;
  bool isOtherExtendCelping = false; // 상대방 연장 여부

  String? uuid; // 사용자 고유 ID

  // @override
  // void initState() {
  //   super.initState();
  //   initializeState();
  // }

  @override
  void initState() {
    super.initState();
    startTimer();
    initAgoraSetup();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // 타이머 시작
  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (celpingWaiting) {
        setState(() {
          if (sec >= 59) {
            sec = 0;
            min += 1;
          } else {
            sec += 1;
          }
          time =
              "${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
        });
      } else {
        timer?.cancel();
      }
    });
  }

  // 아고라 초기화 및 셋업
  Future<void> initAgoraSetup() async {
    final ownerAndCelper = await getOwnerAndCelper();
    final dmRoomData =
        await getDmRoom(ownerAndCelper['owner'], ownerAndCelper['celper']);

    engineRef = await createAgoraRtcEngine(); // 아고라 엔진 초기화

    if (dmRoomData['tmpAgoraToken'] != null) {
      await joinAgoraChannel(
          dmRoomData['tmpAgoraToken'], dmRoomData['tmpChannelName']);
    } else {
      String channelName = generateChannelName(requestForm['idx']);
      String? agoraToken = await getToken(
        // userInfo['idx'],
        channelName,
      );
      await updateDmRoom(
        dmRoomData['tmpRoomIdx'],
        agoraToken ?? "",
        channelName,
      );
      await joinAgoraChannel(
        agoraToken ?? "",
        channelName,
      );
    }

    setState(() {
      loading = false;
    });
  }

  // 채널 이름 생성
  String generateChannelName(int requestIdx) {
    String date = DateTime.now().toString().replaceAll(RegExp(r'[^0-9]'), '');
    return "$requestIdx$date";
  }

  // 아고라 채널 입장
  Future<void> joinAgoraChannel(String token, String channelName) async {
    // 엔진 초기화 및 채널 입장
    await engineRef.joinChannel(token, channelName, null, userInfo['idx']);
    engineRef.addListener('JoinChannelSuccess', (channel, uid, elapsed) {
      setState(() {
        joinSucceed = true;
      });
    });

    engineRef.addListener('UserJoined', (uid, elapsed) {
      setState(() {
        peerIds.add(uid);
        celpingWaiting = false;
      });
    });

    engineRef.addListener('UserOffline', (uid, reason) {
      setState(() {
        peerIds.remove(uid);
      });
    });
  }

  // 셀핑 시작 시간 설정
  Future<void> setStartTime() async {
    setState(() {
      celpingStartTime = DateTime.now().toString();
    });
  }

  // 방 정보 가져오기
  Future<Map<String, dynamic>> getDmRoom(
      Map<String, dynamic> owner, Map<String, dynamic> celper) async {
    // API 호출로 방 정보 가져오기
    final response =
        await DMService(apiClient: apiClient).getDirectMessageRooms({
      "celperUserIdx": owner['idx'],
      "celperIdx": celper['idx'],
      "requestFormIdx": requestForm['idx']
    });

    if (response?.data['content'].isNotEmpty) {
      return {
        "tmpRoomIdx": response?.data['content'][0]['idx'],
        "tmpAgoraToken": response?.data['content'][0]['agoraToken'],
        "tmpChannelName": response?.data['content'][0]['channelName']
      };
    } else {
      final newRoom =
          await DMService(apiClient: apiClient).postDirectMessageRooms({
        "celperUserIdx": owner['idx'],
        "celperIdx": celper['idx'],
        "requestFormIdx": requestForm['idx']
      });
      return {
        "tmpRoomIdx": newRoom?.data['idx'],
        "tmpAgoraToken": null,
        "tmpChannelName": null
      };
    }
  }

  // 소유자 및 셀퍼 정보 가져오기
  Future<Map<String, dynamic>> getOwnerAndCelper() async {
    if (requestForm['celper']['idx'] == userInfo['idx']) {
      return {"owner": requestForm['celper'], "celper": selectCelperInfo};
    } else {
      return {"owner": requestForm['celper'], "celper": userInfo};
    }
  }

  // DM 룸 업데이트
  Future<void> updateDmRoom(
      int roomIdx, String token, String channelName) async {
    await DMService(apiClient: apiClient).putDirectMessageRooms(
        {"roomIdx": roomIdx, "channelName": channelName, "agoraToken": token});
  }

  void initializeState() {
    // 초기 상태 설정
    selectCelperInfo = {}; // 초기화 데이터 필요
    requestForm = {}; // 초기화 데이터 필요
    from = ""; // 초기화 데이터 필요
    celpy = null; // 초기화 데이터 필요
    celpingModeSet = null; // 초기화 데이터 필요
  }

  // void startTimer() {
  //   // 타이머 시작
  //   Future.delayed(Duration(seconds: 1), () {
  //     if (celpingWaiting) {
  //       setState(() {
  //         if (sec >= 59) {
  //           sec = 0;
  //           min += 1;
  //         } else {
  //           sec += 1;
  //         }
  //         time =
  //             "${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
  //       });
  //       startTimer();
  //     }
  //   });
  // }

  void resetTimer() {
    // 타이머 리셋
    setState(() {
      min = 0;
      sec = 0;
      time = "00:00";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buildBody(),
      // Center(
      //   child: Text("Flutter 상태 변환 코드 구현 중"),
      // ),
    );
  }

  // 타이머 시작
  // void startTimer() {
  //   timer = Timer.periodic(Duration(seconds: 1), (_) {
  //     if (celpingWaiting) {
  //       setState(() {
  //         if (sec >= 59) {
  //           sec = 0;
  //           min += 1;
  //         } else {
  //           sec += 1;
  //         }
  //         time =
  //             "${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
  //       });
  //     } else {
  //       timer?.cancel();
  //     }
  //   });
  // }

  // 초기화 작업
  Future<void> initCelping() async {
    // API 호출로 데이터 초기화
    setState(() {
      loading = false; // 데이터 로드 완료
    });
  }

  // UI 빌드 함수
  Widget buildBody() {
    if (celpingWaiting) {
      return Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/celping/wating-bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 상단 대기 메시지
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "셀핑 연결중",
                  style: TextStyle(
                      fontSize: 34,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  "잠시만 기다려주세요",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                Container(
                  margin: EdgeInsets.only(top: 20),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    "대기중에는 포인트가 차감되지 않습니다.",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
            // 로딩 인디케이터 또는 사용자 정보
            loading
                ? Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      Text("요청자",
                          style: TextStyle(fontSize: 20, color: Colors.white)),
                      Text(userInfo['profileName'] ?? "",
                          style: TextStyle(fontSize: 16, color: Colors.white)),
                      CircleAvatar(
                        radius: 47,
                        backgroundColor: Colors.white,
                        backgroundImage: userInfo['celperFiles']?.isNotEmpty ??
                                false
                            ? NetworkImage(userInfo['celperFiles'][0]['url'])
                            : AssetImage("assets/common/character-mymmy.png")
                                as ImageProvider,
                      ),
                      SizedBox(height: 16),
                      CircleAvatar(
                        radius: 47,
                        backgroundColor: Colors.white,
                        backgroundImage: selectCelperInfo['celperFiles']
                                    ?.isNotEmpty ??
                                false
                            ? NetworkImage(
                                selectCelperInfo['celperFiles'][0]['url'])
                            : AssetImage("assets/common/character-mymmy.png")
                                as ImageProvider,
                      ),
                      Text(selectCelperInfo['profileName'] ?? "",
                          style: TextStyle(fontSize: 16, color: Colors.white)),
                      Text("셀퍼",
                          style: TextStyle(fontSize: 20, color: Colors.white)),
                    ],
                  ),
            // 하단 대기시간 및 취소 버튼
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("대기시간",
                        style: TextStyle(fontSize: 16, color: Colors.white)),
                    SizedBox(width: 15),
                    Text(time,
                        style: TextStyle(fontSize: 16, color: Colors.white)),
                  ],
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    // primary: Colors.white,
                    backgroundColor: Colors.white,
                    fixedSize: Size(295, 46),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32)),
                  ),
                  onPressed: () {
                    // 뒤로 가기 로직
                    Navigator.of(context).pop();
                  },
                  child: Text("취소하기",
                      style: TextStyle(fontSize: 14, color: Colors.black)),
                ),
              ],
            ),
          ],
        ),
      );
    } else {
      return Center(child: Text("셀핑 시작됨"));
    }
  }
}
