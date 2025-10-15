import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'celping_service.dart'; // API 호출을 묶은 서비스
import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart'; // Agora RTC 엔진 라이브러리
// import 'celping_service.dart'; // API 호출을 묶은 서비스

class UserAdminCallViewNew extends StatefulWidget {
  final String navigation;
  final String token;
  final String channelName;
  final int roomIdx;
  final bool joinSucceed;
  final List<int> peerIds;
  final RtcEngine agoraEngine;
  final String messageId;
  final dynamic myInfo;
  final dynamic oppoInfo;
  final dynamic requestForm;
  final DateTime celpingStartTime;
  final Function addOppoChatDto;
  final bool receiveCelpingEnd;
  final bool oppoVideoViewVisible;
  final bool oppoLeave;

  const UserAdminCallViewNew({
    Key? key,
    required this.navigation,
    required this.token,
    required this.channelName,
    required this.roomIdx,
    required this.joinSucceed,
    required this.peerIds,
    required this.agoraEngine,
    required this.messageId,
    required this.myInfo,
    required this.oppoInfo,
    required this.requestForm,
    required this.celpingStartTime,
    required this.addOppoChatDto,
    required this.receiveCelpingEnd,
    required this.oppoVideoViewVisible,
    required this.oppoLeave,
  }) : super(key: key);

  @override
  _UserAdminCallViewNewState createState() => _UserAdminCallViewNewState();
}

class _UserAdminCallViewNewState extends State<UserAdminCallViewNew> {
  bool first = true;
  bool endModalVisible = false;
  bool endBtnClick = false; // 종료 모달에서 종료 버튼 클릭 여부
  String celpingEndTime = '';

  // 완료 바텀시트 관련 상태
  bool btmFirst = true;
  final sheetRef = GlobalKey();
  final List<String> snapPoints = ['70%'];
  bool sheetState = false;
  String sheetMode = ''; // 완료시트 또는 리뷰시트

  bool messageView = false;
  bool myVideoView = true;
  bool iconView = true;

  bool videoEnable = true;
  bool oppoViewOff = true;

  List<dynamic> tempChatList = [];

  bool doReviewBtnClick = false;

  String firstReqState = 'video'; // 초기 요청 상태 (video, voice, chat)

  bool moreIconView = false;

  bool firstEnd = false;

  @override
  void initState() {
    super.initState();
    initializeAgoraEngine();
  }

  Future<void> initializeAgoraEngine() async {
    // Agora RTC 엔진 초기화
    await widget.agoraEngine.initialize(const RtcEngineContext(
      appId: 'YOUR_APP_ID', // Agora App ID
    ));

    await widget.agoraEngine
        .setChannelProfile(ChannelProfileType.channelProfileLiveBroadcasting);
    await widget.agoraEngine
        .setClientRole(role: ClientRoleType.clientRoleBroadcaster);
    widget.agoraEngine.registerEventHandler(
      RtcEngineEventHandler(
        // 채널 참가 성공
        onJoinChannelSuccess: (
          RtcConnection connection,
          int uid,
        ) {
          print('채널 참가 성공: ${connection.channelId}, 사용자 ID: $uid');
        },

        // 사용자 참가
        onUserJoined: (RtcConnection connection, int uid, int elapsed) {
          print('채널: ${connection.channelId}에 사용자 $uid 참가');
        },

        // 사용자 퇴장
        onUserOffline:
            (RtcConnection connection, int uid, UserOfflineReasonType reason) {
          print('채널: ${connection.channelId}에서 사용자 $uid 퇴장, 이유: $reason');
        },
      ),
    );

    // widget.agoraEngine.registerEventHandler(RtcEngineEventHandler(
    //   onJoinChannelSuccess: (
    //     channel,
    //     int uid,
    //   ) {
    //     // onJoinChannelSuccess: (String channel, int uid, int elapsed) {
    //     print('채널에 성공적으로 참가: ${channel.channelId}, uid: $uid');
    //   },
    //   onUserJoined: (_, int uid, int elapsed) {
    //     // onUserJoined: (int uid, int elapsed) {
    //     print('사용자 참가: $uid');
    //   },
    //   onUserOffline: (_, int uid, UserOfflineReasonType reason) {
    //     // onUserOffline: (int uid, UserOfflineReasonType reason) {
    //     // userOffline: (int uid, UserOfflineReasonType reason) {
    //     print('사용자 퇴장: $uid');
    //   },
    // ));

    await widget.agoraEngine.joinChannel(
      token: widget.token,
      channelId: widget.channelName,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  Future<void> toggleVideo(bool enable) async {
    // 비디오 활성화/비활성화 토글
    setState(() => videoEnable = enable);
    await widget.agoraEngine.muteLocalVideoStream(!enable);
  }

  Future<void> endCall() async {
    // 종료 처리 로직
    setState(() => sheetMode = 'completeBtmSheet');
    await widget.agoraEngine.leaveChannel();
    CelpingService.completeRequest(widget.roomIdx);
  }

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
      body: Stack(
        children: [
          videoEnable
              ? AgoraVideoView(
                  controller: VideoViewController(
                    rtcEngine: widget.agoraEngine,
                    canvas: const VideoCanvas(uid: 0),
                  ),
                )
              : Container(color: Colors.black),

          // 아이콘 영역
          if (iconView)
            Positioned(
              bottom: 20,
              left: 20,
              child: Row(
                children: [
                  IconButton(
                    icon:
                        Icon(videoEnable ? Icons.videocam : Icons.videocam_off),
                    onPressed: () => toggleVideo(!videoEnable),
                  ),
                  IconButton(
                    icon: const Icon(Icons.call_end),
                    onPressed: endCall,
                  ),
                ],
              ),
            ),

          // 종료 팝업
          if (endModalVisible)
            Center(
              child: AlertDialog(
                title: const Text('통화를 종료하시겠습니까?'),
                actions: [
                  TextButton(
                    onPressed: () => setState(() => endModalVisible = false),
                    child: const Text('취소'),
                  ),
                  TextButton(
                    onPressed: endCall,
                    child: const Text('종료'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// CelpingService.dart 파일
class CelpingService {
  static Future<void> postReview(Map<String, dynamic> data) async {
    // 리뷰 등록
    print('리뷰 등록: $data');
  }

  static Future<void> completeRequest(int requestId) async {
    // 요청 완료 처리
    print('요청 완료 처리: $requestId');
  }
}

// class UserAdminCallViewNew extends StatefulWidget {
//   final String navigation;
//   final String token;
//   final String channelName;
//   final int roomIdx;
//   final bool joinSucceed;
//   final List<int> peerIds;
//   final RTCVideoRenderer localRenderer;
//   final RTCVideoRenderer remoteRenderer;
//   final dynamic engineRef;
//   final String messageId;
//   final dynamic myInfo;
//   final dynamic oppoInfo;
//   final dynamic requestForm;
//   final DateTime celpingStartTime;
//   final Function addOppoChatDto;
//   final bool receiveCelpingEnd;
//   final bool oppoVideoViewVisible;
//   final bool oppoLeave;

//   const UserAdminCallViewNew({
//     Key? key,
//     required this.navigation,
//     required this.token,
//     required this.channelName,
//     required this.roomIdx,
//     required this.joinSucceed,
//     required this.peerIds,
//     required this.localRenderer,
//     required this.remoteRenderer,
//     required this.engineRef,
//     required this.messageId,
//     required this.myInfo,
//     required this.oppoInfo,
//     required this.requestForm,
//     required this.celpingStartTime,
//     required this.addOppoChatDto,
//     required this.receiveCelpingEnd,
//     required this.oppoVideoViewVisible,
//     required this.oppoLeave,
//   }) : super(key: key);

//   @override
//   _UserAdminCallViewNewState createState() => _UserAdminCallViewNewState();
// }

// class _UserAdminCallViewNewState extends State<UserAdminCallViewNew> {
//   bool first = true;
//   bool endModalVisible = false;
//   bool endBtnClick = false; // 종료 모달에서 종료 버튼 클릭 여부
//   String celpingEndTime = '';

//   // 완료 바텀시트 관련 상태
//   bool btmFirst = true;
//   final sheetRef = GlobalKey();
//   final List<String> snapPoints = ['70%'];
//   bool sheetState = false;
//   String sheetMode = ''; // 완료시트 또는 리뷰시트

//   bool messageView = false;
//   bool myVideoView = true;
//   bool iconView = true;

//   bool videoEnable = true;
//   bool oppoViewOff = true;

//   List<dynamic> tempChatList = [];

//   bool doReviewBtnClick = false;

//   String firstReqState = 'video'; // 초기 요청 상태 (video, voice, chat)

//   bool moreIconView = false;

//   bool firstEnd = false;

//   @override
//   void initState() {
//     super.initState();
//     initializeState();
//   }

//   void initializeState() {
//     // 초기화 로직 구현: 요청 타입에 따라 초기 상태 설정
//     switch (firstReqState) {
//       case 'video':
//         setState(() {
//           videoEnable = true;
//           oppoViewOff = true;
//           iconView = true;
//         });
//         break;
//       case 'voice':
//         setState(() {
//           videoEnable = false;
//           iconView = true;
//         });
//         break;
//       case 'chat':
//         setState(() {
//           videoEnable = false;
//           messageView = true;
//           iconView = true;
//         });
//         break;
//     }
//   }

//   Future<void> toggleVideo(bool enable) async {
//     // 비디오 활성화/비활성화 토글
//     setState(() => videoEnable = enable);
//     if (enable) {
//       widget.localRenderer.srcObject = await createLocalMediaStream('local');
//     } else {
//       widget.localRenderer.srcObject = null;
//     }
//   }

//   Future<void> endCall() async {
//     // 종료 처리 로직
//     setState(() => sheetMode = 'completeBtmSheet');
//     CelpingService.completeRequest(widget.roomIdx);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('셀핑 서비스'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => setState(() => endModalVisible = true),
//         ),
//       ),
//       body: Stack(
//         children: [
//           videoEnable
//               ? RTCVideoView(widget.localRenderer,
//                   objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover)
//               : Container(color: Colors.black),

//           // 아이콘 영역
//           if (iconView)
//             Positioned(
//               bottom: 20,
//               left: 20,
//               child: Row(
//                 children: [
//                   IconButton(
//                     icon:
//                         Icon(videoEnable ? Icons.videocam : Icons.videocam_off),
//                     onPressed: () => toggleVideo(!videoEnable),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.call_end),
//                     onPressed: endCall,
//                   ),
//                 ],
//               ),
//             ),

//           // 종료 팝업
//           if (endModalVisible)
//             Center(
//               child: AlertDialog(
//                 title: const Text('통화를 종료하시겠습니까?'),
//                 actions: [
//                   TextButton(
//                     onPressed: () => setState(() => endModalVisible = false),
//                     child: const Text('취소'),
//                   ),
//                   TextButton(
//                     onPressed: endCall,
//                     child: const Text('종료'),
//                   ),
//                 ],
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// // CelpingService.dart 파일
// class CelpingService {
//   static Future<void> postReview(Map<String, dynamic> data) async {
//     // 리뷰 등록
//     print('리뷰 등록: $data');
//   }

//   static Future<void> completeRequest(int requestId) async {
//     // 요청 완료 처리
//     print('요청 완료 처리: $requestId');
//   }
// }
