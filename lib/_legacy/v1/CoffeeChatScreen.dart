// import 'package:flutter/material.dart';
// import 'package:lms_app/_chukchuk/page/coffeechat/CoffeeChatCompleteScreen.dart';
// import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';
// import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/ParticipantCard.dart';
// import 'package:lms_app/_chukchuk/widget/coffeechat/QuestionTile.dart';
// import 'dart:async';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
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
//   // late SttService _sttService;
//   // final SttService _sttService = SttService();
//   RecordingService _recordingService = RecordingService(AgoraService());
//   // final RecordingService _recordingService = RecordingService();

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

//   // Future<void> _initialize() async {
//   //   _recordingService = RecordingService(_agoraService);
//   //   _sttService = SttService(_agoraService);
//   //   generateChannelId();
//   //   await [Permission.microphone].request();
//   //   await _sttService.initialize();
//   //   // await _sttService.initializeAgora();
//   //   await _joinCall();
//   //   await _startRecording();
//   //   // ✅ 타이머 시작 (두 유저가 같은 타이머를 공유)
//   //   ref.read(coffeeChatControllerProvider.notifier).startChatTimer();
//   // }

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

//   /// **🔹 타이머 시작 (커피챗 제한 시간)**
//   // void _startTimer() {
//   //   Timer.periodic(const Duration(seconds: 1), (timer) {
//   //     if (remainingTime > 0) {
//   //       setState(() => remainingTime--);
//   //     } else {
//   //       timer.cancel();
//   //       _endChat();
//   //     }
//   //   });
//   // }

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
//     setState(() => isEnded = true);
//     await _sttService
//         .leaveAgoraChannel(); // ✅ `dispose()` 대신 `leaveChannel()` 사용
//     await _stopRecording();

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//           builder: (context) => CoffeeChatCompleteScreen(
//                 mentorId: widget.mentorId,
//                 menteeId: widget.menteeId,
//                 userId: widget.userId,
//                 sessionId: widget.sessionId,
//               )),
//     );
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
//     if (isMentor) {
//       final mentor = ref.watch(mentorProfileProvider(widget.mentorId));
//       return mentor.when(data: (mentor) {
//         // ✅ 멘토 정보 로딩 성공
//         return Scaffold(
//           appBar: AppBar(title: Text("안녕하세요, ${mentor?.name} 멘토님")),
//           body: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 ChatTimer(
//                   startTimeUtc:
//                       chatNotifier.getStartTime() ?? DateTime.now().toUtc(),
//                   isMentorJoined: chatNotifier.isMentorJoined, // ✅ 멘토 입장 여부 추가
//                   isMenteeJoined: chatNotifier.isMenteeJoined, // ✅ 멘티 입장 여부 추가
//                   onChatReady: () {
//                     // ✅ 커피챗 시작 시 실행할 함수
//                     print("🎯 커피챗 시작!");
//                     chatNotifier.startChatTimer(); // 커피챗 타이머 시작
//                   },
//                 ),
//                 // ChatTimer(
//                 //   startTimeUtc:
//                 //       chatNotifier.getStartTime() ?? DateTime.now().toUtc(),
//                 //   // remainingTime: chatNotifier.getRemainingTime(),
//                 // ), // ✅ 타이머 값 동기화
//                 // ChatTimer(remainingTime: remainingTime),
//                 const SizedBox(height: 16),
//                 ParticipantSection(
//                   isMentor: isMentor,
//                   isMentee: !isMentor,
//                   // mentor: mentor,
//                 ),
//                 const SizedBox(height: 24),
//                 QuestionList(sttService: _sttService),
//                 RecordingControlSection(
//                   channel: _channelId,
//                   uid: _uid.toString(),
//                   // "527841",
//                   resourceId: _resourceId,
//                   sid: _sid,
//                   recordingService: _recordingService,
//                   onEndChat: _leaveCall,
//                   onRecordingStart: () => _startRecording(_uid.toString()),
//                   onRecordingStop: _stopRecording,
//                 ),
//                 AudioControlSection(
//                   agoraService: _agoraService,
//                   // isMuted: isMuted,
//                   // isSpeakerOn: isSpeakerOn,
//                   // onMuteToggle: () => setState(() => isMuted = !isMuted),
//                   // onSpeakerToggle: () =>
//                   //     setState(() => isSpeakerOn = !isSpeakerOn),
//                   onEndChat: _leaveCall,
//                 ),
//               ],
//             ),
//           ),
//         );
//       }, loading: () {
//         return const Scaffold(
//           body: Center(child: CircularProgressIndicator()),
//         );
//       }, error: (error, stackTrace) {
//         return Scaffold(
//           body: Center(child: Text("Error: $error")),
//         );
//       });
//     }
//     // 멘티
//     return Scaffold(
//       appBar: AppBar(title: const Text("○○○ 멘토 커피챗")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ChatTimer(
//               startTimeUtc:
//                   chatNotifier.getStartTime() ?? DateTime.now().toUtc(),
//               isMentorJoined: chatNotifier.isMentorJoined, // ✅ 멘토 입장 여부 추가
//               isMenteeJoined: chatNotifier.isMenteeJoined, // ✅ 멘티 입장 여부 추가
//               onChatReady: () {
//                 // ✅ 커피챗 시작 시 실행할 함수
//                 print("🎯 커피챗 시작!");
//                 chatNotifier.startChatTimer(); // 커피챗 타이머 시작
//               },
//             ),
//             // ChatTimer(
//             //   startTimeUtc:
//             //       chatNotifier.getStartTime() ?? DateTime.now().toUtc(),
//             //   // remainingTime: chatNotifier.getRemainingTime(),
//             // ), // ✅ 타이머 값 동기화
//             // ChatTimer(remainingTime: remainingTime),
//             const SizedBox(height: 16),
//             ParticipantSection(
//               isMentor: widget.userId == widget.mentorId,
//               isMentee: widget.userId == widget.menteeId,
//             ),
//             const SizedBox(height: 24),
//             QuestionList(sttService: _sttService),
//             RecordingControlSection(
//               channel: _channelId,
//               uid: _uid.toString(),
//               // "527841",
//               resourceId: _resourceId,
//               sid: _sid,
//               recordingService: _recordingService,
//               onEndChat: _leaveCall,
//               onRecordingStart: () => _startRecording(_uid.toString()),
//               onRecordingStop: _stopRecording,
//             ),
//             AudioControlSection(
//               agoraService: _agoraService,
//               // isMuted: isMuted,
//               // isSpeakerOn: isSpeakerOn,
//               // onMuteToggle: () => setState(() => isMuted = !isMuted),
//               // onSpeakerToggle: () => setState(() => isSpeakerOn = !isSpeakerOn),
//               onEndChat: _leaveCall,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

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
//             // => recordingService.startRecording(channel, uid),
//             child: const Text("녹음 시작"),
//           ),
//           // 녹음 중지 버튼
//           ElevatedButton(
//             onPressed: onRecordingStop,
//             // =>
//             //     recordingService.stopRecording(channel, resourceId!, sid!, uid),
//             child: const Text("녹음 중지"),
//           ),
//           // 종료 버튼
//           // ElevatedButton(
//           //   onPressed: onEndChat,
//           //   child: const Text("종료"),
//           // ),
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

// // class ChatTimer extends StatefulWidget {
// //   final DateTime startTimeUtc;
// //   final VoidCallback onChatReady;
// //   final bool isMentorJoined;
// //   final bool isMenteeJoined;

// //   const ChatTimer({
// //     super.key,
// //     required this.startTimeUtc,
// //     required this.onChatReady,
// //     required this.isMentorJoined,
// //     required this.isMenteeJoined,
// //   });

// //   @override
// //   _ChatTimerState createState() => _ChatTimerState();
// // }

// // class _ChatTimerState extends State<ChatTimer> {
// //   late Timer _timer;
// //   late Duration _remainingTime;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _updateRemainingTime();

// //     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
// //       _updateRemainingTime();
// //       if (_remainingTime.inSeconds <= 0) {
// //         if (widget.isMentorJoined && widget.isMenteeJoined) {
// //           timer.cancel();
// //           widget.onChatReady(); // ✅ 둘 다 입장 + 시간이 지났다면 커피챗 시작!
// //         }
// //       }
// //     });
// //   }

// //   void _updateRemainingTime() {
// //     final now = DateTime.now().toUtc();
// //     setState(() {
// //       _remainingTime = widget.startTimeUtc.difference(now);
// //       if (_remainingTime.isNegative) {
// //         _remainingTime = Duration.zero; // 음수 방지
// //       }
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _timer.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final int hours = _remainingTime.inHours;
// //     final int minutes = _remainingTime.inMinutes.remainder(60);
// //     final int seconds = _remainingTime.inSeconds.remainder(60);

// //     return Text(
// //       "커피챗 시작까지: ${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}",
// //       style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //     );
// //   }
// // }

// class ParticipantSection extends ConsumerWidget {
//   final bool isMentor;
//   final bool isMentee;

//   const ParticipantSection({
//     super.key,
//     required this.isMentor,
//     required this.isMentee,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Expanded(
//           child: ParticipantCard(
//             profileLetter: "신",
//             name: "신멘토",
//             isSelected: isMentor, // ✅ 멘토가 선택된 경우 강조
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ParticipantCard(
//             profileLetter: "김",
//             name: "김멘티",
//             isSelected: isMentee, // ✅ 멘티가 선택된 경우 강조
//           ),
//         ),
//       ],
//     );
//   }
// }

// // class ParticipantSection extends StatelessWidget {
// //   final bool isMentor;
// //   final bool isMentee;

// //   const ParticipantSection({
// //     super.key,
// //     required this.isMentor,
// //     required this.isMentee,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: [
// //         Expanded(
// //           child: ParticipantCard(
// //             profileLetter: "신",
// //             name: "신멘토",
// //             isSelected: isMentor,
// //           ),
// //         ),
// //         const SizedBox(width: 16),
// //         Expanded(
// //           child: ParticipantCard(
// //             profileLetter: "김",
// //             name: "김멘티",
// //             isSelected: isMentee,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// class QuestionList extends StatelessWidget {
//   final SttService sttService;

//   const QuestionList({super.key, required this.sttService});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<String>(
//       stream: sttService.sttStream,
//       initialData: "🎤 음성을 입력하세요...",
//       builder: (context, snapshot) {
//         if (snapshot.hasError) {
//           return const Text("Error");
//         }
//         if (!snapshot.hasData) {
//           return const Text("No data");
//         }
//         return Column(
//           children: [
//             ListView(
//               shrinkWrap: true,
//               children: const [
//                 QuestionTile(question: "Q1. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
//                 QuestionTile(question: "Q2. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
//                 QuestionTile(question: "Q3. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
//               ],
//             ),
//             Container(
//               padding: const EdgeInsets.all(12),
//               margin: const EdgeInsets.only(top: 10),
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Text(
//                 snapshot.data ?? "🎤 음성을 입력하세요...",
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// class AudioControlSection extends StatelessWidget {
//   final AgoraService agoraService;
//   final VoidCallback onEndChat;

//   const AudioControlSection({
//     super.key,
//     required this.agoraService,
//     required this.onEndChat,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       color: Colors.grey[200],
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           // 음소거 버튼
//           TextButton(
//             onPressed: () => agoraService.toggleMute(),
//             child: StreamBuilder<bool>(
//               stream: agoraService.muteStatusStream,
//               initialData: false,
//               builder: (context, snapshot) {
//                 final isMuted = snapshot.data ?? false;
//                 return Text(
//                   isMuted ? "음소거 해제" : "음소거",
//                   style: const TextStyle(fontSize: 16),
//                 );
//               },
//             ),
//           ),
//           // 스피커 버튼
//           TextButton(
//             onPressed: () => agoraService.toggleSpeaker(),
//             child: StreamBuilder<bool>(
//               stream: agoraService.speakerStatusStream,
//               initialData: false,
//               builder: (context, snapshot) {
//                 final isSpeakerOn = snapshot.data ?? false;
//                 return Text(
//                   isSpeakerOn ? "스피커 끄기" : "스피커",
//                   style: const TextStyle(fontSize: 16),
//                 );
//               },
//             ),
//           ),
//           // 종료 버튼
//           ElevatedButton(
//             onPressed: onEndChat,
//             child: const Text("종료"),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // class ChatTimer extends StatefulWidget {
// //   final DateTime startTimeUtc;

// //   const ChatTimer({super.key, required this.startTimeUtc});

// //   @override
// //   _ChatTimerState createState() => _ChatTimerState();
// // }

// // class _ChatTimerState extends State<ChatTimer> {
// //   late Timer _timer;
// //   late Duration _remainingTime;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _remainingTime = widget.startTimeUtc.difference(DateTime.now().toUtc());

// //     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
// //       if (_remainingTime.inSeconds > 0) {
// //         setState(() {
// //           _remainingTime =
// //               widget.startTimeUtc.difference(DateTime.now().toUtc());
// //         });
// //       } else {
// //         timer.cancel();
// //         // 커피챗 자동 시작
// //         print("🎯 커피챗 시작!");
// //       }
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _timer.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     // ✅ 올바른 HH:mm:ss 형식으로 변환
// //     final int hours = _remainingTime.inHours;
// //     final int minutes = _remainingTime.inMinutes.remainder(60);
// //     final int seconds = _remainingTime.inSeconds.remainder(60);
// //     return Text(
// //       "커피챗 시작까지: ${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}",
// //       // "커피챗 시작까지: ${_remainingTime.inMinutes}:${(_remainingTime.inSeconds % 60).toString().padLeft(2, '0')}",
// //       style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //     );
// //   }
// // }

// // class ChatTimer extends StatelessWidget {
// //   final int remainingTime;

// //   const ChatTimer({super.key, required this.remainingTime});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         Text(
// //           "${(remainingTime ~/ 60).toString().padLeft(2, '0')}:${(remainingTime % 60).toString().padLeft(2, '0')}",
// //           style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
// //         ),
// //         const SizedBox(height: 8),
// //         const Text(
// //           "원활한 커피챗을 위해 이어폰 착용을 권장합니다.",
// //           style: TextStyle(fontSize: 14, color: Colors.grey),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class AudioControlSection extends StatelessWidget {
// //   final bool isMuted;
// //   final bool isSpeakerOn;
// //   final VoidCallback onMuteToggle;
// //   final VoidCallback onSpeakerToggle;
// //   final VoidCallback onEndChat;

// //   const AudioControlSection({
// //     super.key,
// //     required this.isMuted,
// //     required this.isSpeakerOn,
// //     required this.onMuteToggle,
// //     required this.onSpeakerToggle,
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
// //           TextButton(
// //             onPressed: onMuteToggle,
// //             child: Text(isMuted ? "음소거 해제" : "음소거",
// //                 style: const TextStyle(fontSize: 16)),
// //           ),
// //           TextButton(
// //             onPressed: onSpeakerToggle,
// //             child: Text(isSpeakerOn ? "스피커 끄기" : "스피커",
// //                 style: const TextStyle(fontSize: 16)),
// //           ),
// //           ElevatedButton(
// //             onPressed: onEndChat,
// //             child: const Text("종료"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class CoffeeChatScreen extends ConsumerStatefulWidget {
// //   final String mentorId;
// //   final String menteeId;
// //   final String userId; // 현재 사용자 ID

// //   const CoffeeChatScreen({
// //     super.key,
// //     required this.mentorId,
// //     required this.menteeId,
// //     required this.userId,
// //   });

// //   @override
// //   ConsumerState<CoffeeChatScreen> createState() => _CoffeeChatScreenState();
// // }

// // class _CoffeeChatScreenState extends ConsumerState<CoffeeChatScreen> {
// //   final SttService _sttService = SttService();
// //   bool isMuted = false;
// //   bool isSpeakerOn = false;
// //   bool isEnded = false;
// //   int remainingTime = 10; // 10초 (테스트용)

// //   String? _chatSessionId; // ✅ Add this line to store session ID

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initialize();
// //     _startTimer();
// //   }

// //   Future<void> _initialize() async {
// //     await [Permission.microphone].request();
// //     await _sttService.initializeAgora();

// //     // ✅ 커피챗 세션 생성
// //     final session = await ref
// //         .read(coffeeChatControllerProvider.notifier)
// //         .createChatSession(600, DateTime.now().toString());
// //     setState(() {
// //       _chatSessionId = session?.id;
// //     });

// //     // ✅ 음성 채널 참여
// //     if (_chatSessionId != null) {
// //       await _joinCall();
// //     }
// //   }

// //   // /// **🔹 초기화 (권한 요청 & Agora 세팅)**
// //   // Future<void> _initialize() async {
// //   //   await [Permission.microphone].request();
// //   //   await _sttService.initializeAgora();
// //   // }

// //   /// **🔹 타이머 시작**
// //   void _startTimer() {
// //     Timer.periodic(const Duration(seconds: 1), (timer) {
// //       if (remainingTime > 0) {
// //         setState(() => remainingTime--);
// //       } else {
// //         timer.cancel();
// //         _endChat();
// //       }
// //     });
// //   }

// //   /// **🔹 음성 채널 참여**
// //   Future<void> _joinCall() async {
// //     await _sttService.joinAgoraChannel();
// //   }

// //   /// **🔹 음성 채널 퇴장**
// //   Future<void> _leaveCall() async {
// //     await _sttService.leaveAgoraChannel();
// //     _endChat();
// //   }

// //   /// **🔹 종료 처리**
// //   void _endChat() {
// //     setState(() => isEnded = true);
// //     _sttService.dispose();
// //     NextScreen.iOS(context, CoffeeChatCompleteScreen());
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final user = ref.watch(currentUserProvider);
// //     bool isMentor = widget.userId == widget.mentorId;
// //     bool isMentee = widget.userId == widget.menteeId;
// //     if (isMentor) {
// //       final mentor = ref.watch(mentorProfileProvider(widget.mentorId));
// //     }
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("○○○ 멘토 커피챗")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             // 🔹 타이머 표시
// //             Text(
// //               "${(remainingTime ~/ 60).toString().padLeft(2, '0')}:${(remainingTime % 60).toString().padLeft(2, '0')}",
// //               style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 8),
// //             const Text(
// //               "원활한 커피챗을 위해 이어폰 착용을 권장합니다.",
// //               style: TextStyle(fontSize: 14, color: Colors.grey),
// //             ),
// //             const SizedBox(height: 16),
// //             // 🔹 멘토/멘티 카드 (역할에 따라 표시)
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 Expanded(
// //                   child: ParticipantCard(
// //                     profileLetter: "멘",
// //                     name: "멘토",
// //                     isSelected: isMentor,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: ParticipantCard(
// //                     profileLetter: "멘",
// //                     name: "멘티",
// //                     isSelected: isMentee,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             // 🔹 멘토/멘티 카드
// //             // const Row(
// //             //   mainAxisAlignment: MainAxisAlignment.center,
// //             //   children: [
// //             //     Expanded(
// //             //         child: ParticipantCard(
// //             //             profileLetter: "신", name: "신멘토", isSelected: true)),
// //             //     SizedBox(width: 16),
// //             //     Expanded(
// //             //         child: ParticipantCard(
// //             //             profileLetter: "김", name: "김멘티", isSelected: false)),
// //             //   ],
// //             // ),
// //             const SizedBox(height: 24),

// //             // 🔹 질문 리스트
// //             Expanded(
// //               child: StreamBuilder<String>(
// //                 stream: _sttService.sttStream, // 🔹 실시간 STT 반영
// //                 initialData: "🎤 음성을 입력하세요...",
// //                 builder: (context, snapshot) {
// //                   return Column(
// //                     children: [
// //                       Expanded(
// //                         child: ListView(
// //                           children: const [
// //                             QuestionTile(
// //                                 question: "Q1. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                             QuestionTile(
// //                                 question: "Q2. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                             QuestionTile(
// //                                 question: "Q3. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                           ],
// //                         ),
// //                       ),
// //                       // 🔹 STT 텍스트 반영
// //                       Container(
// //                         padding: const EdgeInsets.all(12),
// //                         margin: const EdgeInsets.only(top: 10),
// //                         decoration: BoxDecoration(
// //                           color: Colors.grey[200],
// //                           borderRadius: BorderRadius.circular(8),
// //                         ),
// //                         child: Text(
// //                           snapshot.data ?? "🎤 음성을 입력하세요...",
// //                           style: const TextStyle(fontSize: 16),
// //                         ),
// //                       ),
// //                     ],
// //                   );
// //                 },
// //               ),
// //             ),

// //             // 🔹 음소거 및 스피커 버튼
// //             Container(
// //               padding: const EdgeInsets.symmetric(vertical: 12),
// //               color: Colors.grey[200],
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                 children: [
// //                   TextButton(
// //                     onPressed: () => setState(() => isMuted = !isMuted),
// //                     child: Text(
// //                       isMuted ? "음소거 해제" : "음소거",
// //                       style: const TextStyle(fontSize: 16),
// //                     ),
// //                   ),
// //                   TextButton(
// //                     onPressed: () => setState(() => isSpeakerOn = !isSpeakerOn),
// //                     child: Text(
// //                       isSpeakerOn ? "스피커 끄기" : "스피커",
// //                       style: const TextStyle(fontSize: 16),
// //                     ),
// //                   ),
// //                   ElevatedButton(
// //                     onPressed: _leaveCall,
// //                     child: const Text("종료"),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class CoffeeChatScreen extends StatefulWidget {
// //   const CoffeeChatScreen({super.key});

// //   @override
// //   _CoffeeChatScreenState createState() => _CoffeeChatScreenState();
// // }

// // class _CoffeeChatScreenState extends State<CoffeeChatScreen> {
// //   bool isMuted = false;
// //   bool isSpeakerOn = false;

// //   int remainingTime = 10;
// //   // 60; // 1분 카운트다운
// //   bool isEnded = false; // ✅ 종료 여부 플래그

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer(); // ✅ 타이머 시작
// //   }

// //   void _startTimer() {
// //     Timer.periodic(const Duration(seconds: 1), (timer) {
// //       if (remainingTime > 0) {
// //         setState(() {
// //           remainingTime--;
// //         });
// //       } else {
// //         timer.cancel();
// //         _endChat(); // ✅ 1분 후 종료 화면으로 전환
// //       }
// //     });
// //   }

// //   void _endChat() {
// //     setState(() {
// //       isEnded = true; // ✅ 종료 상태로 전환
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("○○○ 멘토 커피챗"),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.open_in_new),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             // ✅ 종료 상태일 경우 UI 변경
// //             if (!isEnded) ...[
// // // 타이머 표시
// //               Text(
// //                 "${(remainingTime ~/ 60).toString().padLeft(2, '0')}:${(remainingTime % 60).toString().padLeft(2, '0')}",
// //                 // "20:00",
// //                 style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 8),
// //               const Text(
// //                 "원활한 커피챗을 위해 이어폰 착용을 권장합니다.",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey),
// //               ),
// //               const SizedBox(height: 16),

// //               // 멘토/멘티 카드
// //               const Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Expanded(
// //                       child: ParticipantCard(
// //                           profileLetter: "신", name: "신멘토", isSelected: true)),
// //                   SizedBox(width: 16),
// //                   Expanded(
// //                       child: ParticipantCard(
// //                           profileLetter: "김", name: "김멘티", isSelected: false)),
// //                 ],
// //               ),
// //               const SizedBox(height: 24),

// //               // 질문 리스트
// //               Expanded(
// //                 child: ListView(
// //                   children: const [
// //                     QuestionTile(question: "Q1. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                     QuestionTile(question: "Q2. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                     QuestionTile(question: "Q3. 멘토에게 궁금한 점을 솔직하게 작성해주세요."),
// //                   ],
// //                 ),
// //               ),
// //             ]
// //             // ✅ 종료 상태일 경우 UI 변경
// //             else ...[
// //               // ✅ **종료 UI**
// //               const Text(
// //                 "00:00",
// //                 style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 8),
// //               const Text(
// //                 "원활한 커피챗을 위해 이어폰 착용을 권장합니다.",
// //                 style: TextStyle(fontSize: 14, color: Colors.grey),
// //               ),
// //               const SizedBox(height: 16),

// //               // 🔹 멘토/멘티 카드 (종료 후에도 유지)
// //               const Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Expanded(
// //                       child: ParticipantCard(
// //                           profileLetter: "신", name: "신멘토", isSelected: true)),
// //                   SizedBox(width: 16),
// //                   Expanded(
// //                       child: ParticipantCard(
// //                           profileLetter: "김", name: "김멘티", isSelected: false)),
// //                 ],
// //               ),
// //               const SizedBox(height: 24),

// //               // 🔹 종료 안내 메시지
// //               Container(
// //                 width: double.infinity,
// //                 padding: const EdgeInsets.all(16),
// //                 decoration: BoxDecoration(
// //                   color: Colors.grey[200],
// //                   borderRadius: BorderRadius.circular(8),
// //                 ),
// //                 child: const Column(
// //                   crossAxisAlignment: CrossAxisAlignment.center,
// //                   children: [
// //                     Text(
// //                       "대화 시간이 종료되었습니다.",
// //                       style:
// //                           TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //                     ),
// //                     SizedBox(height: 8),
// //                     Text(
// //                       "마무리 인사 후 커피챗을 종료해주세요.\n"
// //                       "1분 후 예고 없이 커피챗이 종료됩니다.",
// //                       textAlign: TextAlign.center,
// //                       style: TextStyle(fontSize: 14, color: Colors.grey),
// //                     ),
// //                   ],
// //                 ),
// //               ).onTap(
// //                 () {
// //                   // ✅ 커피챗 종료
// //                   NextScreen.iOS(context, CoffeeChatCompleteScreen());
// //                 },
// //               ),
// //               const Spacer(),

// //               // 🔹 음소거 및 스피커 버튼 (비활성화)
// //               // Container(
// //               //   padding: const EdgeInsets.symmetric(vertical: 12),
// //               //   color: Colors.grey[200],
// //               //   child: const Row(
// //               //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //               //     children: [
// //               //       Text("음소거",
// //               //           style: TextStyle(fontSize: 16, color: Colors.grey)),
// //               //       Text("스피커",
// //               //           style: TextStyle(fontSize: 16, color: Colors.grey)),
// //               //     ],
// //               //   ),
// //               // ),
// //             ],

// //             // 음소거 및 스피커 버튼
// //             Container(
// //               padding: const EdgeInsets.symmetric(vertical: 12),
// //               color: Colors.grey[200],
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                 children: [
// //                   TextButton(
// //                     onPressed: () => setState(() => isMuted = !isMuted),
// //                     child: Text(
// //                       isMuted ? "음소거 해제" : "음소거",
// //                       style: const TextStyle(fontSize: 16),
// //                     ),
// //                   ),
// //                   TextButton(
// //                     onPressed: () => setState(() => isSpeakerOn = !isSpeakerOn),
// //                     child: Text(
// //                       isSpeakerOn ? "스피커 끄기" : "스피커",
// //                       style: const TextStyle(fontSize: 16),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
