import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'dart:typed_data';
import 'package:protobuf/protobuf.dart';
import 'package:flutter/services.dart';

class SttTest extends StatefulWidget {
  @override
  _SttTestState createState() => _SttTestState();
}

class _SttTestState extends State<SttTest> {
  final String appId = 'f1f52b45e17a4cbd9ea59e83779cc001'; // Agora App ID
  String channelName = '100320230920153001'; // 채널 이름
  RtcEngine? _engine;

  @override
  void initState() {
    super.initState();
    _initializeAgora(); // Agora 초기화 함수 호출
  }

  // Agora 초기화 함수
  Future<void> _initializeAgora() async {
    _engine = createAgoraRtcEngine();
    await _engine!.initialize(RtcEngineContext(appId: appId));
    String agoraToken = await _getAgoraToken(67, channelName); // 토큰 가져오기
    print('Agora Token: $agoraToken');

    await _engine!.enableAudio();
    await _engine!.enableVideo();

    // 채널 성공적으로 연결 시 이벤트 리스너
    _engine!.registerEventHandler(RtcEngineEventHandler(
      onJoinChannelSuccess: (connection, elapsed) {
        print(
            'JoinChannelSuccess: ${connection.channelId}, ${connection.localUid}');
        _postStt(1, channelName); // STT 시작 요청
      },
      onStreamMessage:
          (connection, remoteUid, streamId, data, length, sentTs) async {
        print(
            'StreamMessage: remoteUid: $remoteUid, streamId: $streamId, data length: $length');
        await _parseSubtitleData(data);
      },
      // onStreamMessage: (uid, streamId, data) async {
      //   print('StreamMessage: $uid, $streamId, $data');
      //   await _parseSubtitleData(data);
      // },
    ));

    await _engine!.joinChannel(
      token: agoraToken,
      channelId: channelName,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  // Agora 토큰 가져오기 (API 호출)
  Future<String> _getAgoraToken(int uid, String channelName) async {
    // 여기에 토큰을 가져오는 API 호출 로직 추가
    return 'your_generated_token'; // 더미 값
  }

  // STT 시작 요청
  Future<void> _postStt(int vendor, String channelName) async {
    // 여기에 STT 요청 API 호출 로직 추가
    print('STT 요청 보냄: $vendor, $channelName');
  }

  // STT 데이터를 파싱하여 자막 생성
  Future<void> _parseSubtitleData(Uint8List data) async {
    try {
      // ProtoBuf 데이터 파싱 (예: proto 메시지 구조 사용)
      print('STT 데이터 파싱 중...');
      // 파싱 로직 구현
    } catch (e) {
      print('STT 데이터 파싱 에러: $e');
    }
  }

  // 메인 화면 UI 빌드
  Widget buildBody() {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: AgoraVideoView(
              controller: VideoViewController(
                rtcEngine: _engine!,
                canvas: const VideoCanvas(uid: 0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buildBody(), // buildBody를 호출하여 UI 렌더링
    );
  }

  @override
  void dispose() {
    _engine?.leaveChannel(); // 채널 나가기
    _engine?.release(); // Agora 엔진 해제
    super.dispose();
  }
}
