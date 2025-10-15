import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'celping_service.dart'; // API 호출을 묶은 서비스

class UserCelperCallViewNew extends StatefulWidget {
  final String navigation;
  final String token;
  final String channelName;
  final int roomIdx;
  final bool joinSucceed;
  final List<int> peerIds;
  final RtcEngine engineRef;
  final String messageId;
  final dynamic myInfo;
  final dynamic oppoInfo;
  final dynamic requestForm;
  final DateTime celpingStartTime;
  final bool receiveCelpingEnd;
  final bool oppoVideoViewVisible;
  final bool oppoLeave;

  const UserCelperCallViewNew({
    Key? key,
    required this.navigation,
    required this.token,
    required this.channelName,
    required this.roomIdx,
    required this.joinSucceed,
    required this.peerIds,
    required this.engineRef,
    required this.messageId,
    required this.myInfo,
    required this.oppoInfo,
    required this.requestForm,
    required this.celpingStartTime,
    required this.receiveCelpingEnd,
    required this.oppoVideoViewVisible,
    required this.oppoLeave,
  }) : super(key: key);

  @override
  _UserCelperCallViewNewState createState() => _UserCelperCallViewNewState();
}

class _UserCelperCallViewNewState extends State<UserCelperCallViewNew> {
  bool first = true;
  bool endModalVisible = false;
  bool endBtnClick = false;
  String celpingEndTime = '';

  bool btmFirst = true;
  // final GlobalKey<BottomSheetState> sheetRef = GlobalKey();
  final List<String> snapPoints = ['70%'];
  bool sheetState = false;
  String sheetMode = '';

  bool messageView = false;
  bool myVideoView = true;
  bool iconView = false;

  bool videoEnable = true;
  bool oppoViewOff = true;

  List<dynamic> tempChatList = [];

  bool doReviewBtnClick = false;

  String firstReqState = 'video';

  bool moreIconView = false;

  DateTime? stopTime;

  bool firstEnd = false;

  @override
  void initState() {
    super.initState();
    initializeAgoraEngine();
    determineInitialViewState();
  }

  Future<void> initializeAgoraEngine() async {
    // Agora 엔진 초기화
    await widget.engineRef
        .initialize(const RtcEngineContext(appId: 'YOUR_APP_ID'));
    await widget.engineRef
        .setChannelProfile(ChannelProfileType.channelProfileLiveBroadcasting);
    await widget.engineRef
        .setClientRole(role: ClientRoleType.clientRoleBroadcaster);

    widget.engineRef.registerEventHandler(RtcEngineEventHandler(
      onJoinChannelSuccess: (RtcConnection connection, int uid) {
        // onJoinChannelSuccess: (RtcConnection connection, int uid, int elapsed) {
        print('채널 참가 성공: ${connection.channelId}, 사용자 ID: $uid');
      },
      onUserJoined: (RtcConnection connection, int uid, int elapsed) {
        print('사용자 참가: ${connection.channelId}, 사용자 ID: $uid');
      },
      onUserOffline:
          (RtcConnection connection, int uid, UserOfflineReasonType reason) {
        print('사용자 퇴장: ${connection.channelId}, 사용자 ID: $uid');
      },
    ));

    await widget.engineRef.joinChannel(
      token: widget.token,
      channelId: widget.channelName,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  void determineInitialViewState() {
    // 요청 타입에 따라 초기 상태 설정
    List<dynamic> requestFormTypes = widget.requestForm['requestFormTypes'];

    if (requestFormTypes.any((type) => type['requestFormType'] == 'VIDEO')) {
      setState(() {
        firstReqState = 'video';
        oppoViewOff = true;
        iconView = true;
      });
    } else if (requestFormTypes
        .any((type) => type['requestFormType'] == 'VOICE')) {
      setState(() {
        firstReqState = 'voice';
        videoEnable = false;
        iconView = true;
      });
    } else if (requestFormTypes
        .any((type) => type['requestFormType'] == 'CHAT')) {
      setState(() {
        firstReqState = 'chat';
        videoEnable = false;
        messageView = true;
        iconView = true;
      });
    }
  }

  void setupBackButtonHandler() {
    // 백 버튼 처리
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ModalRoute.of(context)?.addScopedWillPopCallback(() async {
        if (endModalVisible) {
          setState(() => endModalVisible = false);
          return false;
        } else {
          setState(() => endModalVisible = true);
          return false;
        }
      });
    });
  }

  Future<void> toggleVideo(bool enable) async {
    setState(() => videoEnable = enable);
    await widget.engineRef.muteLocalVideoStream(!enable);
  }

  Future<void> endCall() async {
    setState(() => sheetMode = 'completeBtmSheet');
    await widget.engineRef.leaveChannel();
    CelpingService.completeRequest(widget.roomIdx);
  }

  Future<void> sendReview(String message, double score) async {
    await CelpingService.postReview({
      'targetCelperIdx': widget.oppoInfo['idx'],
      'celperIdx': widget.myInfo['idx'],
      'content': message,
      'score': score,
      'requestFormIdx': widget.requestForm['idx'],
    });
  }

  void handleIconClick(String clickFlag) {
    switch (clickFlag) {
      case 'micOn':
        widget.engineRef.muteLocalAudioStream(false);
        break;
      case 'micOff':
        widget.engineRef.muteLocalAudioStream(true);
        break;
      case 'videoOn':
        toggleVideo(true);
        break;
      case 'videoOff':
        toggleVideo(false);
        break;
      case 'viewBack':
        widget.engineRef.switchCamera();
        break;
      default:
        print('Unknown icon click: $clickFlag');
    }
  }

  // Future<void> initializeAgoraEngine() async {
  //   await widget.engineRef
  //       .initialize(const RtcEngineContext(appId: 'YOUR_APP_ID'));
  //   await widget.engineRef
  //       .setChannelProfile(ChannelProfileType.channelProfileLiveBroadcasting);
  //   await widget.engineRef
  //       .setClientRole(role: ClientRoleType.clientRoleBroadcaster);

  //   widget.engineRef.registerEventHandler(RtcEngineEventHandler(
  //     onJoinChannelSuccess: (RtcConnection connection, int uid) {
  //       // onJoinChannelSuccess: (RtcConnection connection, int uid, int elapsed) {
  //       print('채널 참가 성공: ${connection.channelId}, 사용자 ID: $uid');
  //     },
  //     onUserJoined: (RtcConnection connection, int uid, int elapsed) {
  //       print('사용자 참가: ${connection.channelId}, 사용자 ID: $uid');
  //     },
  //     onUserOffline:
  //         (RtcConnection connection, int uid, UserOfflineReasonType reason) {
  //       print('사용자 퇴장: ${connection.channelId}, 사용자 ID: $uid');
  //     },
  //   ));

  //   await widget.engineRef.joinChannel(
  //     token: widget.token,
  //     channelId: widget.channelName,
  //     uid: 0,
  //     options: const ChannelMediaOptions(),
  //   );
  // }

  // void determineInitialViewState() {
  //   List<dynamic> requestFormTypes = widget.requestForm['requestFormTypes'];

  //   if (requestFormTypes.any((type) => type['requestFormType'] == 'VIDEO')) {
  //     setState(() {
  //       firstReqState = 'video';
  //       oppoViewOff = true;
  //       iconView = true;
  //     });
  //   } else if (requestFormTypes
  //       .any((type) => type['requestFormType'] == 'VOICE')) {
  //     setState(() {
  //       firstReqState = 'voice';
  //       videoEnable = false;
  //       iconView = true;
  //     });
  //   } else if (requestFormTypes
  //       .any((type) => type['requestFormType'] == 'CHAT')) {
  //     setState(() {
  //       firstReqState = 'chat';
  //       videoEnable = false;
  //       messageView = true;
  //       iconView = true;
  //     });
  //   }
  // }

  // Future<void> toggleVideo(bool enable) async {
  //   setState(() => videoEnable = enable);
  //   await widget.engineRef.muteLocalVideoStream(!enable);
  // }

  // Future<void> endCall() async {
  //   setState(() => sheetMode = 'completeBtmSheet');
  //   await widget.engineRef.leaveChannel();
  //   CelpingService.completeRequest(widget.roomIdx);
  // }

  // Future<void> sendReview(String message, double score) async {
  //   await CelpingService.postReview({
  //     'targetCelperIdx': widget.oppoInfo['idx'],
  //     'celperIdx': widget.myInfo['idx'],
  //     'content': message,
  //     'score': score,
  //     'requestFormIdx': widget.requestForm['idx'],
  //   });
  // }

  // void handleIconClick(String clickFlag) {
  //   switch (clickFlag) {
  //     case 'micOn':
  //       widget.engineRef.muteLocalAudioStream(false);
  //       break;
  //     case 'micOff':
  //       widget.engineRef.muteLocalAudioStream(true);
  //       break;
  //     case 'videoOn':
  //       toggleVideo(true);
  //       break;
  //     case 'videoOff':
  //       toggleVideo(false);
  //       break;
  //     case 'viewBack':
  //       widget.engineRef.switchCamera();
  //       break;
  //     default:
  //       print('Unknown icon click: $clickFlag');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('셀핑 서비스'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => setState(() => endModalVisible = true),
        ),
      ),
      body: buildBody(),
      // Stack(
      //   children: [
      //     videoEnable
      //         ? AgoraVideoView(
      //             controller: VideoViewController(
      //               rtcEngine: widget.engineRef,
      //               canvas: const VideoCanvas(uid: 0),
      //             ),
      //           )
      //         : Container(color: Colors.black),
      //     if (iconView)
      //       Positioned(
      //         bottom: 20,
      //         left: 20,
      //         child: Row(
      //           children: [
      //             IconButton(
      //               icon:
      //                   Icon(videoEnable ? Icons.videocam : Icons.videocam_off),
      //               onPressed: () => toggleVideo(!videoEnable),
      //             ),
      //             IconButton(
      //               icon: const Icon(Icons.call_end),
      //               onPressed: endCall,
      //             ),
      //           ],
      //         ),
      //       ),
      //     if (endModalVisible)
      //       Center(
      //         child: AlertDialog(
      //           title: const Text('통화를 종료하시겠습니까?'),
      //           actions: [
      //             TextButton(
      //               onPressed: () => setState(() => endModalVisible = false),
      //               child: const Text('취소'),
      //             ),
      //             TextButton(
      //               onPressed: endCall,
      //               child: const Text('종료'),
      //             ),
      //           ],
      //         ),
      //       ),
      //   ],
      // ),
    );
  }

  Widget buildBody() {
    return Stack(
      children: [
        // 비디오 스트림 뷰
        videoEnable
            ? AgoraVideoView(
                controller: VideoViewController(
                  rtcEngine: widget.engineRef,
                  canvas: const VideoCanvas(uid: 0),
                ),
              )
            : Center(child: Text('비디오 비활성화')),

        // 아이콘 뷰
        if (iconView)
          Positioned(
            bottom: 20,
            left: 20,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(videoEnable ? Icons.videocam : Icons.videocam_off),
                  onPressed: () => setState(() => videoEnable = !videoEnable),
                ),
                IconButton(
                  icon: const Icon(Icons.call_end),
                  onPressed: () => endCall(),
                ),
              ],
            ),
          ),

        // 메시지 창
        if (messageView)
          Positioned(
            bottom: 100,
            left: 10,
            right: 10,
            child: Container(
              height: 200,
              color: Colors.white,
              child: const Text('채팅 메시지 창'),
            ),
          ),

        // 종료 팝업
        if (moreIconView)
          Center(
            child: AlertDialog(
              title: const Text('종료하시겠습니까?'),
              actions: [
                TextButton(
                  onPressed: () => setState(() => moreIconView = false),
                  child: const Text('취소'),
                ),
                TextButton(
                  onPressed: () => endCall(),
                  child: const Text('종료'),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // Future<void> endCall() async {
  //   await widget.engineRef.leaveChannel();
  //   Navigator.pop(context);
  // }
}

// CelpingService.dart 파일
class CelpingService {
  static Future<void> postReview(Map<String, dynamic> data) async {
    print('리뷰 등록: $data');
    // HTTP 요청 로직 추가
  }

  static Future<void> completeRequest(int requestId) async {
    print('요청 완료 처리: $requestId');
    // HTTP 요청 로직 추가
  }

  static Future<void> sendAlarm(Map<String, dynamic> data) async {
    print('알림 전송: $data');
    // HTTP 요청 로직 추가
  }

  static Future<void> putRequestForm(
      int formId, Map<String, dynamic> data) async {
    print('요청 양식 업데이트: $formId, 데이터: $data');
    // HTTP 요청 로직 추가
  }

  static Future<void> putPoint(Map<String, dynamic> data) async {
    print('포인트 업데이트: $data');
    // HTTP 요청 로직 추가
  }
}
