// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/coffeechat/CoffeeChatCompleteScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/AudioControlSection.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/ParticipantCard.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/ParticipantSection.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/QuestionList.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/QuestionTile.dart';
// import 'dart:async';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/TimerCard.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/agora/agora_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/recording/recording_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/stt/stt_service.dart';
// import 'package:lms_app/theme/theme_provider.dart';
// import 'package:logger/logger.dart';
// import 'package:permission_handler/permission_handler.dart';

// class CoffeeChatScreen extends ConsumerStatefulWidget {
//   final String mentorId;
//   final String menteeId;
//   final String userId;
//   final String sessionId;

//   const CoffeeChatScreen({
//     super.key,
//     required this.mentorId,
//     required this.menteeId,
//     required this.userId,
//     required this.sessionId,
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
//     generateUid(widget.userId);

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
//     _channelId =
//         '${widget.sessionId}${widget.mentorId}${widget.menteeId}'.split('-')[0];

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
//                   mentorId: widget.mentorId,
//                   menteeId: widget.menteeId,
//                   userId: widget.userId,
//                   sessionId: widget.sessionId,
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
//     final isMentor = widget.userId == widget.mentorId;
//     final mentor = ref.watch(mentorProfileProvider(widget.mentorId));
//     final themeRef = ref.watch(themeProvider);
//     if (isMentor) {
//       ref
//           .watch(authControllerProvider.notifier)
//           .fetchUserProfile(widget.userId);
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
//           // IconButton(
//           //   color: Colors.red,
//           //   icon: Image.asset(
//           //     'assets/images/ic_logout.png',
//           //     width: 24,
//           //     height: 24,
//           //   ),
//           //   // Icon(Icons.logout, color: Colors.red),
//           //   onPressed: _leaveCall,
//           // ),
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
//                   // secondsRemaining:chatNotifier.getRemainingTime()
//                   // timeText:

//                   // chatNotifier.getRemainingTime().toString(),
//                 ),
//                 // _TimerCardSection(chatNotifier),
//                 const SizedBox(height: 12),
//                 const Text("원활한 커피챗을 위해 이어폰 착용을 권장드려요",
//                     style: TextStyle(fontSize: 14, color: Colors.grey)),
//                 const SizedBox(height: 16),
//                 ParticipantSection(
//                   agoraService: _agoraService,
//                   mentorId: widget.mentorId,
//                   menteeId: widget.menteeId,
//                   isMentor: isMentor,
//                   // isMentee: !isMentor,
//                 ),
//                 // const SizedBox(height: 12),
//                 // const TipBox(),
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

//   // @override
//   // Widget build(BuildContext context) {
//   //   final chatController = ref.watch(coffeeChatControllerProvider);
//   //   final chatNotifier = ref.read(coffeeChatControllerProvider.notifier);

//   //   final isMentor = widget.userId == widget.mentorId;
//   //   if (isMentor) {
//   //     final mentor = ref.watch(mentorProfileProvider(widget.mentorId));
//   //     return mentor.when(data: (mentor) {
//   //       // ✅ 멘토 정보 로딩 성공
//   //       return Scaffold(
//   //         appBar: AppBar(title: Text("안녕하세요, ${mentor?.name} 멘토님")),
//   //         body: Padding(
//   //           padding: const EdgeInsets.all(16),
//   //           child: Column(
//   //             children: [
//   //               ChatTimer(
//   //                 startTimeUtc:
//   //                     chatNotifier.getStartTime() ?? DateTime.now().toUtc(),
//   //                 isMentorJoined: chatNotifier.isMentorJoined, // ✅ 멘토 입장 여부 추가
//   //                 isMenteeJoined: chatNotifier.isMenteeJoined, // ✅ 멘티 입장 여부 추가
//   //                 onChatReady: () {
//   //                   // ✅ 커피챗 시작 시 실행할 함수
//   //                   print("🎯 커피챗 시작!");
//   //                   chatNotifier.startChatTimer(); // 커피챗 타이머 시작
//   //                 },
//   //               ),
//   //               const SizedBox(height: 16),
//   //               ParticipantSection(
//   //                 isMentor: isMentor,
//   //                 isMentee: !isMentor,
//   //                 // mentor: mentor,
//   //               ),
//   //               const SizedBox(height: 24),
//   //               QuestionList(sttService: _sttService),
//   //               RecordingControlSection(
//   //                 channel: _channelId,
//   //                 uid: _uid.toString(),
//   //                 // "527841",
//   //                 resourceId: _resourceId,
//   //                 sid: _sid,
//   //                 recordingService: _recordingService,
//   //                 onEndChat: _leaveCall,
//   //                 onRecordingStart: () => _startRecording(_uid.toString()),
//   //                 onRecordingStop: _stopRecording,
//   //               ),
//   //               AudioControlSection(
//   //                 agoraService: _agoraService,
//   //                 // isMuted: isMuted,
//   //                 // isSpeakerOn: isSpeakerOn,
//   //                 // onMuteToggle: () => setState(() => isMuted = !isMuted),
//   //                 // onSpeakerToggle: () =>
//   //                 //     setState(() => isSpeakerOn = !isSpeakerOn),
//   //                 onEndChat: _leaveCall,
//   //               ),
//   //             ],
//   //           ),
//   //         ),
//   //       );
//   //     }, loading: () {
//   //       return const Scaffold(
//   //         body: Center(child: CircularProgressIndicator()),
//   //       );
//   //     }, error: (error, stackTrace) {
//   //       return Scaffold(
//   //         body: Center(child: Text("Error: $error")),
//   //       );
//   //     });
//   //   }
//   //   // 멘티
//   //   return Scaffold(
//   //     appBar: AppBar(title: const Text("○○○ 멘토 커피챗")),
//   //     body: Padding(
//   //       padding: const EdgeInsets.all(16),
//   //       child: Column(
//   //         children: [
//   //           ChatTimer(
//   //             startTimeUtc:
//   //                 chatNotifier.getStartTime() ?? DateTime.now().toUtc(),
//   //             isMentorJoined: chatNotifier.isMentorJoined, // ✅ 멘토 입장 여부 추가
//   //             isMenteeJoined: chatNotifier.isMenteeJoined, // ✅ 멘티 입장 여부 추가
//   //             onChatReady: () {
//   //               // ✅ 커피챗 시작 시 실행할 함수
//   //               print("🎯 커피챗 시작!");
//   //               chatNotifier.startChatTimer(); // 커피챗 타이머 시작
//   //             },
//   //           ),
//   //           const SizedBox(height: 16),
//   //           ParticipantSection(
//   //             isMentor: widget.userId == widget.mentorId,
//   //             isMentee: widget.userId == widget.menteeId,
//   //           ),
//   //           const SizedBox(height: 24),
//   //           QuestionList(sttService: _sttService),
//   //           RecordingControlSection(
//   //             channel: _channelId,
//   //             uid: _uid.toString(),
//   //             // "527841",
//   //             resourceId: _resourceId,
//   //             sid: _sid,
//   //             recordingService: _recordingService,
//   //             onEndChat: _leaveCall,
//   //             onRecordingStart: () => _startRecording(_uid.toString()),
//   //             onRecordingStop: _stopRecording,
//   //           ),
//   //           AudioControlSection(
//   //             agoraService: _agoraService,
//   //             onEndChat: _leaveCall,
//   //           ),
//   //         ],
//   //       ),
//   //     ),
//   //   );
//   // }

//   void generateUid(String userId) {
//     _uid = _agoraService.convertUUIDToUID(userId);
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

// // class ParticipantSection extends ConsumerWidget {
// //   final bool isMentor;
// //   final bool isMentee;

// //   const ParticipantSection({
// //     super.key,
// //     required this.isMentor,
// //     required this.isMentee,
// //   });

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: [
// //         Expanded(
// //           child: ParticipantCard(
// //             profileLetter: "신",
// //             name: "신멘토",
// //             isSelected: isMentor, // ✅ 멘토가 선택된 경우 강조
// //           ),
// //         ),
// //         const SizedBox(width: 16),
// //         Expanded(
// //           child: ParticipantCard(
// //             profileLetter: "김",
// //             name: "김멘티",
// //             isSelected: isMentee, // ✅ 멘티가 선택된 경우 강조
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }
// // class QuestionList extends ConsumerWidget {
// //   final SttService sttService;

// //   const QuestionList({super.key, required this.sttService});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     return StreamBuilder<String>(
// //       stream: sttService.sttStream,
// //       initialData: "궁금한 점을 구체적으로 작성해주세요.",
// //       builder: (context, snapshot) {
// //         final questionText = snapshot.data ?? "궁금한 점을 구체적으로 작성해주세요.";
// // final themeRef = ref.watch(themeProvider);
// //         return Container(
// //           padding: const EdgeInsets.all(16),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(12),
// //           ),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               // 상단 텍스트 버튼
// //               Align(
// //                 alignment: Alignment.topRight,
// //                 child: Text(
// //                   "사전 질문 전체보기",
// //                   style: TextStyle(
// //                     color: themeRef.primaryColor,
// //                     // Colors.blue[700],
// //                     fontSize: 13,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 8),

// //               // 본문 텍스트 (스크롤 가능하게 처리해도 됨)
// //               Text(
// //                 questionText,
// //                 style: const TextStyle(fontSize: 14, color: Colors.black87),
// //               ),

// //               const SizedBox(height: 16),

// //               // 페이지 인디케이터
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   _dot(active: true),
// //                   const SizedBox(width: 6),
// //                   _dot(),
// //                   const SizedBox(width: 6),
// //                   _dot(),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   Widget _dot({bool active = false}) {
// //     return Container(
// //       width: 6,
// //       height: 6,
// //       decoration: BoxDecoration(
// //         shape: BoxShape.circle,
// //         color: active ? Colors.grey[600] : Colors.grey[400],
// //       ),
// //     );
// //   }
// // }

// // class QuestionList extends StatelessWidget {
// //   final SttService sttService;

// //   const QuestionList({super.key, required this.sttService});

// //   @override
// //   Widget build(BuildContext context) {
// //     return StreamBuilder<String>(
// //       stream: sttService.sttStream,
// //       initialData: "🎤 음성을 입력하세요...",
// //       builder: (context, snapshot) {
// //         if (snapshot.hasError) {
// //           return const Text("Error");
// //         }
// //         if (!snapshot.hasData) {
// //           return const Text("No data");
// //         }
// //         return Column(
// //           children: [
// //             ListView(
// //               shrinkWrap: true,
// //               children: const [
// //                 QuestionTile(question: "Q1. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                 QuestionTile(question: "Q2. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                 QuestionTile(question: "Q3. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //               ],
// //             ),
// //             Container(
// //               padding: const EdgeInsets.all(12),
// //               margin: const EdgeInsets.only(top: 10),
// //               decoration: BoxDecoration(
// //                 color: Colors.grey[200],
// //                 borderRadius: BorderRadius.circular(8),
// //               ),
// //               child: Text(
// //                 snapshot.data ?? "🎤 음성을 입력하세요...",
// //                 style: const TextStyle(fontSize: 16),
// //               ),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }
// // }

// // class AudioControlSection extends StatelessWidget {
// //   final AgoraService agoraService;
// //   final VoidCallback onEndChat;

// //   const AudioControlSection({
// //     super.key,
// //     required this.agoraService,
// //     required this.onEndChat,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(vertical: 12),
// //       color: Colors.grey[200],
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //         children: [
// //           // 음소거 버튼
// //           TextButton(
// //             onPressed: () => agoraService.toggleMute(),
// //             child: StreamBuilder<bool>(
// //               stream: agoraService.muteStatusStream,
// //               initialData: false,
// //               builder: (context, snapshot) {
// //                 final isMuted = snapshot.data ?? false;
// //                 return Text(
// //                   isMuted ? "음소거 해제" : "음소거",
// //                   style: const TextStyle(fontSize: 16),
// //                 );
// //               },
// //             ),
// //           ),
// //           // 스피커 버튼
// //           TextButton(
// //             onPressed: () => agoraService.toggleSpeaker(),
// //             child: StreamBuilder<bool>(
// //               stream: agoraService.speakerStatusStream,
// //               initialData: false,
// //               builder: (context, snapshot) {
// //                 final isSpeakerOn = snapshot.data ?? false;
// //                 return Text(
// //                   isSpeakerOn ? "스피커 끄기" : "스피커",
// //                   style: const TextStyle(fontSize: 16),
// //                 );
// //               },
// //             ),
// //           ),
// //           // 종료 버튼
// //           ElevatedButton(
// //             onPressed: onEndChat,
// //             child: const Text("종료"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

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

// // class TimerCard extends ConsumerStatefulWidget {
// //   final Duration elapsed;

// //   const TimerCard({super.key, required this.elapsed});

// //   @override
// //   ConsumerState<TimerCard> createState() => _TimerCardState();
// // }

// // class _TimerCardState extends ConsumerState<TimerCard> {
// //   bool _showText = true;
// //   Timer? _timer;

// //   @override
// //   void initState() {
// //     super.initState();

// //     // 30초 후 텍스트 숨기기
// //     _timer = Timer(const Duration(seconds: 30), () {
// //       if (mounted) {
// //         setState(() => _showText = false);
// //       }
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _timer?.cancel();
// //     super.dispose();
// //   }

// //   String _formatDuration(Duration duration) {
// //     final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
// //     final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
// //     return "$minutes:$seconds";
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final themeRef = ref.watch(themeProvider);
// //     return Stack(
// //       clipBehavior: Clip.none, // ✅ 아이콘이 밖으로 나올 수 있게 설정
// //       alignment: Alignment.topCenter,
// //       children: [
// //         /// 하단 타이머 카드
// //         Container(
// //           width: double.infinity,
// //           padding: const EdgeInsets.symmetric(vertical: 32),
// //           margin: const EdgeInsets.only(top: 20), // 아이콘 영역 확보
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(12),
// //           ),
// //           child: Center(
// //             child: Text(
// //               _formatDuration(widget.elapsed),
// //               style: const TextStyle(
// //                 fontSize: 36,
// //                 fontWeight: FontWeight.bold,
// //                 color: Colors.black87,
// //               ),
// //             ),
// //           ),
// //         ),

// //         /// 상단 AI 요약 뱃지
// //         Positioned(
// //           top: 6,
// //           child: Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
// //             decoration: BoxDecoration(
// //               color: const Color(0xffD1D3D8),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: Row(
// //               children: [
// //                 const Icon(Icons.graphic_eq, size: 16, color: Colors.white70),
// //                 if (_showText) ...[
// //                   const SizedBox(width: 4),
// //                   Text(
// //                     'AI 요약',
// //                     style: pretendardTextTheme.labelMedium
// //                         ?.copyWith(color: themeRef.whiteColor),
// //                     // TextStyle(
// //                     //   fontSize: 12,
// //                     //   color: Colors.white70,
// //                     //   fontWeight: FontWeight.w500,
// //                     // ),
// //                   ),
// //                 ],
// //               ],
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class TimerCard extends StatefulWidget {
// //   final int secondsRemaining;

// //   const TimerCard({super.key, required this.secondsRemaining});

// //   @override
// //   State<TimerCard> createState() => _TimerCardState();
// // }

// // class _TimerCardState extends State<TimerCard> {
// //   bool _showText = true;
// //   Timer? _timer;

// //   @override
// //   void initState() {
// //     super.initState();
// //     // 30초 후 텍스트 숨기기
// //     _timer = Timer(const Duration(seconds: 30), () {
// //       if (mounted) {
// //         setState(() => _showText = false);
// //       }
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _timer?.cancel();
// //     super.dispose();
// //   }

// //   String _formatTime(int seconds) {
// //     final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
// //     final secs = (seconds % 60).toString().padLeft(2, '0');
// //     return "$minutes:$secs";
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Stack(
// //       alignment: Alignment.topCenter,
// //       children: [
// //         Container(
// //           padding: const EdgeInsets.fromLTRB(16, 36, 16, 32), // 위 여백을 늘림
// //           width: double.infinity,
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(12),
// //           ),
// //           child: Center(
// //             child: Text(
// //               _formatTime(widget.secondsRemaining),
// //               style: const TextStyle(
// //                 fontSize: 36,
// //                 fontWeight: FontWeight.bold,
// //                 color: Colors.black87,
// //               ),
// //             ),
// //           ),
// //         ),

// //         // AI 요약 뱃지
// //         Positioned(
// //           top: -12,
// //           // 6,
// //           child: Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
// //             decoration: BoxDecoration(
// //               color: const Color(0xffD1D3D8),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: Row(
// //               children: [
// //                 const Icon(Icons.graphic_eq, size: 16, color: Colors.white70),
// //                 if (_showText) ...[
// //                   const SizedBox(width: 4),
// //                   const Text(
// //                     'AI 요약',
// //                     style: TextStyle(
// //                       fontSize: 12,
// //                       color: Colors.white70,
// //                       fontWeight: FontWeight.w500,
// //                     ),
// //                   ),
// //                 ],
// //               ],
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class TimerCard extends StatefulWidget {
// //   final String timeText;

// //   const TimerCard({super.key, required this.timeText});

// //   @override
// //   State<TimerCard> createState() => _TimerCardState();
// // }

// // class _TimerCardState extends State<TimerCard> {
// //   bool _showText = true;
// //   Timer? _timer;

// //   @override
// //   void initState() {
// //     super.initState();
// //     // 30초 후 텍스트 숨기기
// //     _timer = Timer(const Duration(seconds: 30), () {
// //       if (mounted) {
// //         setState(() => _showText = false);
// //       }
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(vertical: 32),
// //       width: double.infinity,
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Stack(
// //         alignment: Alignment.topCenter,
// //         children: [
// //           /// 중앙 시간 표시
// //           Center(
// //             child: Text(
// //               widget.timeText,
// //               style: const TextStyle(
// //                 fontSize: 32,
// //                 fontWeight: FontWeight.bold,
// //                 color: Colors.black87,
// //               ),
// //             ),
// //           ),

// //           /// AI 요약 뱃지
// //           Positioned(
// //             top: -12,
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
// //               decoration: BoxDecoration(
// //                 color: const Color(0xffD1D3D8),
// //                 borderRadius: BorderRadius.circular(20),
// //               ),
// //               child: Row(
// //                 children: [
// //                   const Icon(Icons.graphic_eq, size: 16, color: Colors.white70),
// //                   if (_showText) ...[
// //                     const SizedBox(width: 4),
// //                     const Text(
// //                       'AI 요약',
// //                       style: TextStyle(
// //                         fontSize: 12,
// //                         color: Colors.white70,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                   ],
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
