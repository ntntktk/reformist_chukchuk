import 'dart:async';
import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/directMessage/directMessage.dart';
import 'package:logger/logger.dart';

class CelperWaiting extends StatefulWidget {
  final dynamic routeArgs;

  const CelperWaiting({Key? key, required this.routeArgs}) : super(key: key);

  @override
  _CelperWaitingState createState() => _CelperWaitingState();
}

class _CelperWaitingState extends State<CelperWaiting> {
  // 타이머 관련 변수
  bool loading = true;
  String time = "00:00";
  int min = 0;
  int sec = 0;

  // Agora 관련 변수
  final String appId = "f1f52b45e17a4cbd9ea59e83779cc001";
  late RtcEngine _engine;
  int messageId = 1;

  // 상태 관리 변수
  late Map<String, dynamic> userInfo;
  late Map<String, dynamic> selectCelperInfo;
  late Map<String, dynamic> requestForm;
  String? from;
  String? celpy;
  Map<String, dynamic>? celpingModeSet;

  List<int> peerIds = [];
  bool joinSucceed = false;
  bool celperWaiting = true;

  String? tokenG;
  String? channelNameG;
  int? roomIdxG;
  String celpingStartTime = "";

  Map<String, dynamic>? addOppoChatDto;
  bool receiveCelpingEnd = false;
  bool receiveEnd = false;

  String oppoVideoViewVisible = "videoOn";

  // 상대방 연결 상태 관련 변수
  bool userJoin = true;
  int userJoinNum = 0;
  bool oppoLeave = false;

  // 추가 변수
  int? roomIdx;
  Map<String, dynamic>? requestFormOwner;
  Map<String, dynamic>? requestFormCelper;
  String? channelName;
  bool celpingStart = false;
  bool isOtherExtendCelping = false;

  int? uuid;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    _initializeVariables();
    _startTimer();
    _initializeAgora();
  }

  @override
  void dispose() {
    timer?.cancel();
    _engine.leaveChannel();
    _engine.release();
    super.dispose();
  }

  // 변수 초기화
  void _initializeVariables() {
    userInfo = widget.routeArgs['userInfo'];
    selectCelperInfo = widget.routeArgs['selectCelper'];
    requestForm = widget.routeArgs['requestForm'];
    from = widget.routeArgs['clickFrom'];
    celpy = widget.routeArgs['celpy'];
    celpingModeSet = widget.routeArgs['celpingModeSet'];
  }

  // 타이머 시작
  void _startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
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
    });
  }

  // Agora 초기화
  Future<void> _initializeAgora() async {
    _engine = createAgoraRtcEngine();
    await _engine.initialize(
        const RtcEngineContext(appId: "f1f52b45e17a4cbd9ea59e83779cc001"));

    _engine.registerEventHandler(RtcEngineEventHandler(
      onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
        setState(() {
          uuid = connection.localUid;
          joinSucceed = true;
        });
      },
      onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
        setState(() {
          peerIds.add(remoteUid);
          celpingStart = true;
          celperWaiting = false;
        });
      },
      onUserOffline: (RtcConnection connection, int remoteUid,
          UserOfflineReasonType reason) {
        setState(() {
          peerIds.remove(remoteUid);
        });
      },
    ));

    // Agora 채널 참여
    await _engine.enableVideo();
    await _engine.enableAudio();
    await _engine.joinChannel(
      token: tokenG ?? "",
      channelId: channelNameG!,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  // 채널 종료
  Future<void> _endAgoraChannel() async {
    await _engine.leaveChannel();
    await _engine.release();
  }

  //   // Direct Message Room 설정
  //   final ownerAndCelper = await _getOwnerAndCelper();
  //   final dmRoomInfo =
  //       await _getDmRoom(ownerAndCelper['owner'], ownerAndCelper['celper']);

  //   // Agora 토큰 및 채널 설정
  //   if (dmRoomInfo['tmpAgoraToken'] != null) {
  //     await _initAgora(
  //         dmRoomInfo['tmpAgoraToken'], dmRoomInfo['tmpChannelName']);
  //   } else {
  //     final channelNameTemp =
  //         "${requestForm['idx']}${DateTime.now().millisecondsSinceEpoch}";
  //     final agoraToken = await _getAgoraToken(userInfo['idx'], channelNameTemp);
  //     await _updateDMRoom(
  //         dmRoomInfo['tmpRoomIdx'], agoraToken, channelNameTemp);
  //     await _initAgora(agoraToken, channelNameTemp);
  //   }
  // }

  // Owner 및 Celper 정보 가져오기
  Future<Map<String, dynamic>> _getOwnerAndCelper() async {
    Map<String, dynamic> owner;
    Map<String, dynamic> celper;

    if (requestForm['celper']['idx'] == userInfo['idx']) {
      owner = requestForm['celper'];
      celper = selectCelperInfo;
    } else {
      owner = requestForm['celper'];
      celper = userInfo;
    }

    setState(() {
      requestFormOwner = owner;
      requestFormCelper = celper;
    });

    return {'owner': owner, 'celper': celper};
  }

  // Direct Message Room 설정
  Future<Map<String, dynamic>> _getDmRoom(
      Map<String, dynamic> owner, Map<String, dynamic> celper) async {
    final data = {
      'celperUserIdx': owner['idx'],
      'celperIdx': celper['idx'],
      'requestFormIdx': requestForm['idx'],
    };

    final res =
        await DMService(apiClient: apiClient).getDirectMessageRooms(data);
    // final data = res?.data;
    if (res?.data['content'].isNotEmpty) {
      // if (res?.data['data']['content'].isNotEmpty) {
      setState(() {
        roomIdx = res?.data['data']['content'][0]['idx'];
      });
      return {
        'tmpRoomIdx': res?.data['content'][0]['idx'],
        'tmpAgoraToken': res?.data['data']['content'][0]['agoraToken'] == 'x'
            ? null
            : res?.data['data']['content'][0]['agoraToken'],
        'tmpChannelName': res?.data['content'][0]['channelName'],
      };
    }

    final newRoomRes =
        await DMService(apiClient: apiClient).postDirectMessageRooms(data);
    setState(() {
      roomIdx = newRoomRes?.data['idx'];
    });

    return {
      'tmpRoomIdx': newRoomRes?.data['data']['idx'],
      'tmpAgoraToken': null,
      'tmpChannelName': null
    };
  }

  // Agora 초기 설정
  Future<void> _initAgora(String token, String channelName) async {
    await _engine.enableAudio();
    await _engine.enableVideo();
    await _engine.joinChannel(
        token: token,
        channelId: channelName,
        uid: 0,
        options: const ChannelMediaOptions());
  }

  // Direct Message Room 업데이트
  Future<void> _updateDMRoom(
      int roomIdx, String token, String channelName) async {
    await DMService(apiClient: apiClient).putDirectMessageRooms({
      'roomIdx': roomIdx,
      'channelName': channelName,
      'agoraToken': token,
    });
  }

  // Agora 토큰 생성 함수 (추가 필요)
  Future<String> _getAgoraToken(int userId, String channelName) async {
    // API 호출로 Agora 토큰 생성
    // return token;
    return "generated_token"; // 임시 리턴 값
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: celperWaiting ? _buildWaitingSection() : _buildActiveSection(),
      // body: celperWaiting
      //     ? _buildWaitingScreen()
      //     : Center(
      //         child: Text(
      //           "셀핑 연결 완료!",
      //           style: TextStyle(fontSize: 24, color: Colors.white),
      //         ),
      //       ),
    );
  }

  /// 대기 중 화면 구성
  Widget _buildWaitingSection() {
    return Stack(
      children: [
        _buildBackground(),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildWaitingInfo(),
            if (loading)
              const Center(child: CircularProgressIndicator())
            else
              _buildCelperInfo(),
            _buildCancelButton(),
          ],
        ),
      ],
    );
  }

  /// 활성 상태 화면 구성
  Widget _buildActiveSection() {
    return Center(
      child: Text(
        "셀핑 연결 완료",
        style: const TextStyle(fontSize: 24, color: Colors.black),
      ),
    );
  }

  /// 배경 이미지 구성
  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/celping/wating-bg.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  /// 대기 중 정보 구성
  Widget _buildWaitingInfo() {
    return Column(
      children: [
        const SizedBox(height: 140),
        const Text(
          "셀핑 연결중",
          style: TextStyle(
              fontSize: 34, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const Text(
          "잠시만 기다려주세요",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            "대기중에는 포인트가 차감되지 않습니다.",
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ],
    );
  }

  /// 요청자 및 셀퍼 정보 구성
  Widget _buildCelperInfo() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "요청자",
          style: TextStyle(
              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        Text(
          selectCelperInfo?['profileName'] ?? "요청자 이름",
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
        _buildProfileImage(requestForm?['celper']?['celperFiles']?[0]?['url']),
        const SizedBox(height: 16),
        const Divider(color: Colors.white),
        const SizedBox(height: 16),
        _buildProfileImage(requestFormCelper?['celperFiles']?[0]?['url']),
        Text(
          requestFormCelper?['profileName'] ?? "셀퍼 이름",
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
        const Text(
          "셀퍼",
          style: TextStyle(
              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 50),
      ],
    );
  }

  /// 프로필 이미지 위젯
  Widget _buildProfileImage(String? imageUrl) {
    return CircleAvatar(
      radius: 47,
      backgroundColor: Colors.white,
      child: CircleAvatar(
        radius: 44,
        backgroundImage: imageUrl != null
            ? NetworkImage(imageUrl)
            : const AssetImage("assets/common/character-mymmy.png")
                as ImageProvider,
      ),
    );
  }

  /// 취소 버튼 구성
  Widget _buildCancelButton() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "대기시간",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            const SizedBox(width: 15),
            Text(
              time,
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 11),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
              padding:
                  const EdgeInsets.symmetric(horizontal: 100, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
              backgroundColor: Colors.white
              // primary: Colors.white,
              ),
          onPressed: () {
            _engine?.leaveChannel();
            Navigator.pop(context);
          },
          child: const Text(
            "취소하기",
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // 대기 화면
  Widget _buildWaitingScreen() {
    return Container(
      color: Colors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "셀핑 연결중",
            style: TextStyle(
                color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "잠시만 기다려주세요",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          if (loading)
            const CircularProgressIndicator()
          else
            Column(
              children: [
                const Text("대기 시간",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                Text(time,
                    style: const TextStyle(color: Colors.white, fontSize: 16)),
              ],
            ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              await _endAgoraChannel();
              Navigator.pop(context);
            },
            child: const Text("취소하기"),
          ),
        ],
      ),
    );
  }
}
