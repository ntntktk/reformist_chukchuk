// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/coffeechat/CoffeeChatCompleteScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/AudioControlSection.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/ParticipantSection.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/QuestionList.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/TimerCard.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/agora/agora_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/recording/recording_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/stt/stt_service.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:logger/logger.dart';
// import 'package:permission_handler/permission_handler.dart';

// class CoffeeChatScreen extends ConsumerStatefulWidget {
//   final int mentorIdx;
//   final int menteeIdx;
//   final int userIdx;
//   final int sessionIdx;

//   const CoffeeChatScreen({
//     super.key,
//     required this.mentorIdx,
//     required this.menteeIdx,
//     required this.userIdx,
//     required this.sessionIdx,
//   });

//   @override
//   ConsumerState<CoffeeChatScreen> createState() => _CoffeeChatScreenState();
// }

// class _CoffeeChatScreenState extends ConsumerState<CoffeeChatScreen> {
//   final AgoraService _agoraService = AgoraService();
//   SttService _sttService = SttService(AgoraService());
//   RecordingService _recordingService = RecordingService(AgoraService());

//   bool isMuted = false;
//   bool isSpeakerOn = false;
//   bool isEnded = false;
//   // int remainingTime = 600; // ✅ 기본 시간 10분 (초 단위)

//   String? _resourceId;
//   String? _sid;

//   late String _channelId;

//   int _uid = -1;
//   // String _uid = "0";

//   @override
//   void initState() {
//     super.initState();
//     _initialize();
//     // _startTimer();
//   }

//   /// **🔹 초기화 (마이크 권한 요청 및 음성 서비스 세팅)**
//   Future<void> _initialize() async {
//     // 5️⃣ **채널 ID 생성**
//     generateChannelId();

//     //
//     generateUid(widget.userIdx);

//     // 1️⃣ **Agora 엔진 초기화 (먼저 수행)**
//     await _agoraService.initialize();

//     // 2️⃣ **권한 요청 (마이크)**
//     await [Permission.microphone].request();

//     // 3️⃣ **STT 및 레코딩 서비스 인스턴스 생성 (Agora 의존)**
//     _sttService = SttService(_agoraService);
//     _recordingService = RecordingService(_agoraService);

//     // 4️⃣ **STT 서비스 초기화**
//     await _sttService.initialize();

//     // final uid = "527841";
//     // _uid = uid;

//     // 6️⃣ **Agora 채널 입장**
//     await _joinCall(uid: _uid.toString());

//     // 7️⃣ **Agora Cloud Recording 시작**
//     // await _startRecording(_uid.toString());

//     // 8️⃣ **타이머 시작 (두 유저가 같은 타이머를 공유)**
//     ref.read(coffeeChatControllerProvider.notifier).startChatTimer();
//   }

//   void generateChannelId() {
//     _channelId = '${widget.sessionIdx}${widget.mentorIdx}${widget.menteeIdx}'
//         .split('-')[0];

//     // "coffee_chat_room";
//     ref.read(coffeeChatControllerProvider.notifier).createChatSession(
//           600,
//           DateTime.now().toString(),
//           _channelId,
//         );
//   }

//   /// **🔹 Agora Cloud Recording 시작**
//   Future<void> _startRecording(String uid) async {
//     final resourceId = await _recordingService.startRecording(_channelId, uid
//         // "coffee_chat_room",
//         );
//     if (resourceId != null) {
//       _resourceId = resourceId;
//       _sid = await _recordingService.startRecordingSession(
//         _channelId,
//         // "coffee_chat_room",
//         resourceId,
//         uid,
//       );
//     }
//     Logger().i("Resource ID: $_resourceId, SID: $_sid");
//   }

//   /// **🔹 Agora Cloud Recording 중지**
//   Future<void> _stopRecording() async {
//     if (_resourceId != null && _sid != null) {
//       await _recordingService.stopRecording(
//           _channelId,
//           // "coffee_chat_room",
//           _resourceId!,
//           _sid!,
//           _uid.toString());
//     }
//   }

//   /// **🔹 음성 채널 참여**
//   Future<void> _joinCall({required String uid}) async {
//     await _sttService.joinAgoraChannel(
//       channelId: _channelId,
//       uid: uid,
//       // "coffee_chat_room",
//     );
//   }

//   /// **🔹 음성 채널 종료**
//   Future<void> _leaveCall() async {
//     await _sttService.leaveAgoraChannel();
//     _endChat();
//   }

//   /// **🔹 커피챗 종료**
//   void _endChat() async {
//     if (mounted) {}
//     await _sttService
//         .leaveAgoraChannel(); // ✅ `dispose()` 대신 `leaveChannel()` 사용
//     await _stopRecording();
//     if (mounted) {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//             builder: (context) => CoffeeChatCompleteScreen(
//                   mentorIdx: widget.mentorIdx,
//                   menteeIdx: widget.menteeIdx,
//                   userIdx: widget.userIdx,
//                   sessionIdx: widget.sessionIdx,
//                 )),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//     _sttService.dispose();
//     _agoraService.leaveChannel();

//     _endChat();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final chatController = ref.watch(coffeeChatControllerProvider);
//     final chatNotifier = ref.read(coffeeChatControllerProvider.notifier);
//     final isMentor = widget.userIdx == widget.mentorIdx;
//     final mentor = ref.watch(mentorProfileProvider(widget.mentorIdx));
//     final themeRef = ref.watch(themeProvider);
//     if (isMentor) {
//       ref
//           .watch(authControllerProvider.notifier)
//           .fetchUserProfile(widget.userIdx);
//     } else {}

//     return Scaffold(
//       backgroundColor: const Color(0xffF1F4F6),
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         backgroundColor: const Color(0xffF1F4F6),
//         title: mentor.when(
//           data: (mentor) {
//             return Text(
//               "안녕하세요, ${mentor?.name} 멘토님",
//               style: pretendardTextTheme.bodyLarge?.copyWith(),
//             );
//           },
//           loading: () => const Text("멘토 정보 로딩 중..."),
//           error: (error, stackTrace) => const Text("멘토 정보 로딩 실패"),
//           //  Text("${isMentor ? '멘토' : '멘티'} ${widget.userId} 커피챗"),
//         ),
//         actions: [
//           FloatingActionButton(
//               backgroundColor: Color(0xffFF3D55),
//               heroTag: "logout",
//               elevation: 0,
//               mini: true,
//               child: Image.asset(
//                 'assets/images/ic_logout.png',
//                 width: 24,
//                 height: 24,
//               ),
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 // _leaveCall();
//               }),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               children: [
//                 TimerCard(
//                   isSummarizing: true,
//                   elapsed: Duration(seconds: chatNotifier.getRemainingTime()),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text("원활한 커피챗을 위해 이어폰 착용을 권장드려요",
//                     style: TextStyle(fontSize: 14, color: Colors.grey)),
//                 const SizedBox(height: 16),
//                 ParticipantSection(
//                   agoraService: _agoraService,
//                   mentorIdx: widget.mentorIdx,
//                   menteeIdx: widget.menteeIdx,
//                   isMentor: isMentor,
//                 ),
//                 const SizedBox(height: 12),
//                 QuestionList(sttService: _sttService),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//           AudioControlSection(
//             agoraService: _agoraService,
//             onEndChat: _leaveCall,
//           ),
//         ],
//       ),
//     );
//   }

//   void generateUid(int userIdx) {
//     _uid = _agoraService.convertUUIDToUID(userIdx);
//   }
// }

// class RecordingControlSection extends StatelessWidget {
//   final String channel;
//   final String uid;
//   final RecordingService recordingService;
//   final VoidCallback onEndChat;
//   final VoidCallback onRecordingStart;
//   final VoidCallback onRecordingStop;
//   final String? resourceId;
//   final String? sid;

//   const RecordingControlSection({
//     super.key,
//     required this.recordingService,
//     required this.onEndChat,
//     required this.onRecordingStart,
//     required this.onRecordingStop,
//     required this.channel,
//     required this.uid,
//     required this.resourceId,
//     required this.sid,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       color: Colors.grey[200],
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           // 녹음 시작 버튼
//           ElevatedButton(
//             onPressed: onRecordingStart,
//             child: const Text("녹음 시작"),
//           ),
//           // 녹음 중지 버튼
//           ElevatedButton(
//             onPressed: onRecordingStop,
//             child: const Text("녹음 중지"),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ChatTimer extends StatefulWidget {
//   final DateTime startTimeUtc;
//   final VoidCallback onChatReady;
//   final bool isMentorJoined;
//   final bool isMenteeJoined;

//   const ChatTimer({
//     super.key,
//     required this.startTimeUtc,
//     required this.onChatReady,
//     required this.isMentorJoined,
//     required this.isMenteeJoined,
//   });

//   @override
//   _ChatTimerState createState() => _ChatTimerState();
// }

// class _ChatTimerState extends State<ChatTimer> {
//   late Timer _timer;
//   late Duration _remainingTime;
//   late Duration _elapsedTime;
//   bool _isRunning = false;

//   @override
//   void initState() {
//     super.initState();
//     _updateRemainingTime();
//     _elapsedTime = Duration.zero;
//     _startTimer();
//   }

//   void _startTimer() {
//     setState(() => _isRunning = true);
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       setState(() {
//         _updateRemainingTime();
//         _elapsedTime = DateTime.now().toUtc().difference(widget.startTimeUtc);

//         if (_remainingTime.inSeconds <= 0 &&
//             widget.isMentorJoined &&
//             widget.isMenteeJoined) {
//           timer.cancel();
//           widget.onChatReady();
//         }
//       });
//     });
//   }

//   void _stopTimer() {
//     _timer.cancel();
//     setState(() => _isRunning = false);
//   }

//   void _updateRemainingTime() {
//     final now = DateTime.now().toUtc();
//     _remainingTime = widget.startTimeUtc.difference(now);
//     if (_remainingTime.isNegative) {
//       _remainingTime = Duration.zero;
//     }
//   }

//   @override
//   void dispose() {
//     _stopTimer();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final int remainingHours = _remainingTime.inHours;
//     final int remainingMinutes = _remainingTime.inMinutes.remainder(60);
//     final int remainingSeconds = _remainingTime.inSeconds.remainder(60);

//     final int elapsedHours = _elapsedTime.inHours;
//     final int elapsedMinutes = _elapsedTime.inMinutes.remainder(60);
//     final int elapsedSeconds = _elapsedTime.inSeconds.remainder(60);

//     return Column(
//       children: [
//         // ✅ 기존 UI: 커피챗 시작까지 남은 시간
//         Text(
//           "커피챗 시작까지: ${remainingHours.toString().padLeft(2, '0')}:"
//           "${remainingMinutes.toString().padLeft(2, '0')}:"
//           "${remainingSeconds.toString().padLeft(2, '0')}",
//           style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         // ✅ 추가된 UI: 스탑워치 (경과 시간)
//         Text(
//           "경과 시간: ${elapsedHours.toString().padLeft(2, '0')}:"
//           "${elapsedMinutes.toString().padLeft(2, '0')}:"
//           "${elapsedSeconds.toString().padLeft(2, '0')}",
//           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//         ),
//         const SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: _isRunning ? _stopTimer : _startTimer,
//               child: Text(_isRunning ? "일시정지" : "재개"),
//             ),
//             const SizedBox(width: 10),
//             ElevatedButton(
//               onPressed: () {
//                 _stopTimer();
//                 setState(() => _elapsedTime = Duration.zero);
//               },
//               child: const Text("초기화"),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class _TimerCardSection extends StatelessWidget {
//   final CoffeeChatController chatNotifier;
//   const _TimerCardSection(this.chatNotifier);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//             decoration: BoxDecoration(
//               color: const Color(0xffE3E4E8),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text("🎧 AI 요약", style: TextStyle(fontSize: 12)),
//           ),
//           const SizedBox(height: 12),
//           ChatTimer(
//             startTimeUtc: chatNotifier.getStartTime() ?? DateTime.now().toUtc(),
//             isMentorJoined: chatNotifier.isMentorJoined,
//             isMenteeJoined: chatNotifier.isMenteeJoined,
//             onChatReady: () {
//               print("🎯 커피챗 시작!");
//               chatNotifier.startChatTimer();
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// class TipBox extends StatelessWidget {
//   const TipBox({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: const Color(0xffF6F6F6),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Text.rich(
//         TextSpan(
//           children: [
//             TextSpan(
//               text: "Tip ",
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 decoration: TextDecoration.underline,
//               ),
//             ),
//             TextSpan(
//               text: "커피챗은 조용한 공간에서 진행하는 걸 추천드려요",
//               style: pretendardTextTheme.labelLarge?.copyWith(
//                 color: Colors.grey,
//               ),
//             )
//           ],
//         ),
//         style: TextStyle(fontSize: 14, color: Colors.grey),
//       ),
//     );
//   }
// }
