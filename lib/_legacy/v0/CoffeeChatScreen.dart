// import 'dart:typed_data';

// import 'package:flutter/material.dart';
// import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/util/constant.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/agora/agora_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/stt/stt_service.dart';
// import 'package:logger/logger.dart';
// import 'package:permission_handler/permission_handler.dart';
// // import 'stt_service.dart';
// // import 'protobuf/message.pb.dart'; // ProtoBuf 변환을 위한 파일

// const String agoraAppId = Constants.agoraAppId;
// // "5a27bec741284830afc89cc05bee4b7b";
// // "YOUR_AGORA_APP_ID"; // 아고라 App ID 입력
// const String channelName = "coffee_chat_room"; // 채널 이름
// const String token = Constants.agoraToken;

// // const String agoraAppId = "YOUR_AGORA_APP_ID"; // 아고라 App ID
// // const String channelName = "coffee_chat_room"; // 채널 이름
// // const String serverUrl =
// // "http://localhost:3000/transcription"; // 🔥 NestJS 서버 URL
// //  "YOUR_SERVER_URL"; // 실시간 자막 서버 API
// String? taskId; // 실시간 변환 ID
// String? builderToken; // API 토큰

// class CoffeeChatScreen extends StatefulWidget {
//   const CoffeeChatScreen({super.key});

//   @override
//   _CoffeeChatScreenState createState() => _CoffeeChatScreenState();
// }

// class _CoffeeChatScreenState extends State<CoffeeChatScreen> {
//   late SttService _sttService;
//   // final SttService _sttService = SttService();
//   bool isInCall = false;
//   String sttText = "🎤 음성을 입력하세요...";

//   @override
//   void initState() {
//     super.initState();
//     _initialize();
//     // _initAgora();
//   }

//   /// **🔹 1. 아고라 SDK 초기화**
//   // Future<void> _initAgora() async {
//   //   await [Permission.microphone].request();
//   //   _sttService.engine = createAgoraRtcEngine();
//   //   await _sttService.engine
//   //       ?.initialize(const RtcEngineContext(appId: agoraAppId));
//   //   await _sttService.engine?.enableAudio();
//   //   await _sttService.engine
//   //       ?.setChannelProfile(ChannelProfileType.channelProfileCommunication);

//   //   final dataStreamId =
//   //       await _sttService.engine!.createDataStream(const DataStreamConfig(
//   //     ordered: true,
//   //     syncWithAudio: true,
//   //   ));

//   //   Logger().d("Data Stream ID: $dataStreamId");

//   //   _sttService.engine?.registerEventHandler(
//   //     RtcEngineEventHandler(
//   //       onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
//   //         setState(() {
//   //           isInCall = true;
//   //           // participants.add("You"); // 자신 추가
//   //         });
//   //         // startTranscription();
//   //       },
//   //       onLeaveChannel: (RtcConnection connection, RtcStats stats) {
//   //         setState(() {
//   //           isInCall = false;
//   //           // participants.remove("You"); // 나간 경우 제거
//   //         });
//   //         // stopTranscription();
//   //       },
//   //       onUserJoined: (RtcConnection connection, int uid, int elapsed) {
//   //         setState(() {
//   //           // participants.add("User $uid"); // 참여자 추가
//   //         });
//   //       },
//   //       onUserOffline:
//   //           (RtcConnection connection, int uid, UserOfflineReasonType reason) {
//   //         setState(() {
//   //           // participants.remove("User $uid"); // 나간 사용자 제거
//   //         });
//   //       },
//   //       onStreamMessage: (RtcConnection connection, int uid, int streamId,
//   //           Uint8List message, int messageType, int messageSize) {
//   //         // _processTranscriptionData(message);
//   //       },
//   //     ),
//   //   );
//   // }

//   Future<void> _initialize() async {
//     _sttService = SttService(AgoraService());
//     await [Permission.microphone].request();
//     await _sttService.initialize();
//     // await _sttService.initializeAgora();
//   }

//   /// **Agora 채널 입장 & STT 스트림 시작**
//   // Future<void> _joinChannel() async {
//   //   await _sttService.engine!.joinChannel(
//   //     token: Constants.agoraToken,
//   //     // "YOUR_AGORA_TOKEN",
//   //     channelId: "coffee_chat_room",
//   //     uid: DateTime.now().millisecondsSinceEpoch,
//   //     // 0,
//   //     options: const ChannelMediaOptions(),
//   //   );

//   //   setState(() => isInCall = true);
//   //   _listenToSttStream();
//   // }

//   /// **Agora 채널 퇴장 & STT 스트림 종료**
//   // Future<void> _leaveChannel() async {
//   //   await _sttService.engine!.leaveChannel();
//   //   setState(() => isInCall = false);
//   // }

//   /// **실시간 STT 데이터 수신**
//   // void _listenToSttStream() {
//   //   _sttService.getRealTimeTranscription().listen((text) {
//   //     setState(() => sttText = text);
//   //   });
//   // }

//   @override
//   void dispose() {
//     // _sttService.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Agora 실시간 STT 자막")),
//       body: Column(
//         children: [
//           Expanded(
//             child: StreamBuilder<String>(
//               stream: _sttService.sttStream, // 🔹 STT 데이터 반영
//               initialData: "🎤 음성을 입력하세요...",
//               builder: (context, snapshot) {
//                 return Center(
//                   child: Text(
//                     snapshot.data ?? "🎤 음성을 입력하세요...",
//                     style: TextStyle(fontSize: 24),
//                   ),
//                 );
//               },
//             ),
//           ),
//           // Expanded(
//           //     child:
//           //         Center(child: Text(sttText, style: TextStyle(fontSize: 24)))),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               ElevatedButton(
//                 onPressed: () {},
//                 //  isInCall ? _leaveChannel : _joinChannel,
//                 child: Text(isInCall ? "통화 종료" : "통화 시작"),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // class CoffeeChatScreen extends ConsumerStatefulWidget {
// // // class CoffeeChatScreen extends StatefulWidget {
// //   // final Map<String, dynamic> expert;
// //   final ExpertModel? expert;
// //   // final ExpertProfileModel? expert;

// //   const CoffeeChatScreen({super.key, required this.expert}
// //       //   {
// //       //   required this.expert,
// //       // }
// //       );

// //   @override
// //   _CoffeeChatScreenState createState() => _CoffeeChatScreenState();
// // }

// // class _CoffeeChatScreenState extends ConsumerState<CoffeeChatScreen> {
// // // class _CoffeeChatScreenState extends State<CoffeeChatScreen> {
// //   bool isInCall = false;
// //   bool isMuted = false;
// //   late RtcEngine _engine;
// //   String subtitle = "";
// //   List<String> participants = ["호스트"]; // 참여자 리스트 (예제)
// //   List<Expert> experts = [];

// //   @override
// //   void initState() {
// //     super.initState();
// //     init();
// //     _initAgora();
// //   }

// //   init() {
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       ref
// //           .read(authControllerProvider.notifier)
// //           .fetchUserProfile(widget.expert?.userId);
// //     });
// //   }

// //   /// **🔹 1. 아고라 SDK 초기화**
// //   Future<void> _initAgora() async {
// //     await [Permission.microphone].request();
// //     _engine = createAgoraRtcEngine();
// //     await _engine.initialize(const RtcEngineContext(appId: agoraAppId));
// //     await _engine.enableAudio();
// //     await _engine
// //         .setChannelProfile(ChannelProfileType.channelProfileCommunication);

// //     _engine.registerEventHandler(
// //       RtcEngineEventHandler(
// //         onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
// //           setState(() {
// //             isInCall = true;
// //             participants.add("You"); // 자신 추가
// //           });
// //           startTranscription();
// //         },
// //         onLeaveChannel: (RtcConnection connection, RtcStats stats) {
// //           setState(() {
// //             isInCall = false;
// //             participants.remove("You"); // 나간 경우 제거
// //           });
// //           stopTranscription();
// //         },
// //         onUserJoined: (RtcConnection connection, int uid, int elapsed) {
// //           setState(() {
// //             participants.add("User $uid"); // 참여자 추가
// //           });
// //         },
// //         onUserOffline:
// //             (RtcConnection connection, int uid, UserOfflineReasonType reason) {
// //           setState(() {
// //             participants.remove("User $uid"); // 나간 사용자 제거
// //           });
// //         },
// //         onStreamMessage: (RtcConnection connection, int uid, int streamId,
// //             Uint8List message, int messageType, int messageSize) {
// //           _processTranscriptionData(message);
// //         },
// //       ),
// //     );
// //   }

// //   /// **🔹 2. 아고라 채널 입장**
// //   Future<void> _joinChannel() async {
// //     await _engine.joinChannel(
// //       token: token,
// //       channelId: channelName,
// //       uid: 0,
// //       options: const ChannelMediaOptions(),
// //     );
// //   }

// //   /// **🔹 3. 아고라 채널 퇴장**
// //   Future<void> _leaveChannel() async {
// //     await _engine.leaveChannel();
// //   }

// //   /// **🔹 4. 음소거 토글**
// //   void _toggleMute() {
// //     setState(() => isMuted = !isMuted);
// //     _engine.muteLocalAudioStream(isMuted);
// //   }

// //   /// **🔹 5. 실시간 자막 변환 시작**
// //   Future<void> startTranscription() async {
// //     final response = await http
// //         .post(Uri.parse('$serverUrl/start-transcribing/$channelName'));
// //     if (response.statusCode == 200) {
// //       taskId = jsonDecode(response.body)['taskId'];
// //       builderToken = jsonDecode(response.body)['builderToken'];
// //     }
// //   }

// //   /// **🔹 6. 실시간 자막 변환 종료**
// //   Future<void> stopTranscription() async {
// //     if (taskId == null || builderToken == null) return;
// //     await http
// //         .post(Uri.parse('$serverUrl/stop-transcribing/$taskId/$builderToken'));
// //   }

// //   /// **🔹 7. 실시간 자막 데이터 처리**
// //   /// **🔹 2. Agora에서 받은 데이터 디코딩 (Protobuf -> Text)**
// //   void _processTranscriptionData(Uint8List message) {
// //     try {
// //       // ✅ Protobuf 메시지 디코딩
// //       Message text = Message.fromBuffer(message);

// //       setState(() {
// //         subtitle = text.words.map((word) => word.text).join(" ");
// //       });

// //       print("✅ Agora 자막 업데이트: $subtitle");
// //     } catch (e) {
// //       print("❌ 자막 디코딩 오류: $e");
// //     }
// //   }

// //   /// **🔹 3. 실시간 자막을 표시하는 위젯 추가**
// //   Widget _buildSubtitleDisplay() {
// //     return Padding(
// //       padding: EdgeInsets.all(20),
// //       child: Container(
// //         padding: EdgeInsets.all(10),
// //         decoration: BoxDecoration(
// //           color: Colors.grey[200],
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         child: Text(
// //           subtitle,
// //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //         ),
// //       ),
// //     );
// //   }

// //   // void _processTranscriptionData(Uint8List message) {
// //   //   setState(() {
// //   //     subtitle = utf8.decode(message);
// //   //   });
// //   // }

// //   @override
// //   void dispose() {
// //     _leaveChannel();
// //     stopTranscription();
// //     _engine.release();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final userState = ref.watch(authControllerProvider);

// //     return userState.when(
// //       data: (user) => Scaffold(
// //         backgroundColor: Colors.grey[100],
// //         appBar: AppBar(
// //           backgroundColor: Colors.white,
// //           title: Text(
// //             "☕ ${user?.fullName}님과 커피챗",
// //             // "☕ ${widget.expert?.name}님과 커피챗",
// //             // "☕ ${widget.expert["name"]}님과 커피챗",
// //           ),
// //           elevation: 0,
// //         ),
// //         body: Column(
// //           children: [
// //             _buildProfileSection(user: user), // 🔹 1. 상단 프로필 정보
// //             _buildParticipantList(), // 🔹 2. 참여자 리스트
// //             _buildSubtitleDisplay(), // 🔹 3. 실시간 자막 표시
// //             _buildAudioControls(), // 🔹 4. 음성 모드 상태 변경
// //             _buildCallButtons(), // 🔹 5. 클럽하우스 스타일 버튼
// //           ],
// //         ),
// //       ),
// //       loading: () => Center(child: CircularProgressIndicator()),
// //       error: (error, stackTrace) => Center(child: Text("Error: $error")),
// //     );
// //   }

// //   /// **🔹 1. 상단 프로필 정보**
// //   Widget _buildProfileSection({UserModel? user}) {
// //     return Padding(
// //       padding: EdgeInsets.all(20),
// //       child: Row(
// //         children: [
// //           CircleAvatar(
// //             backgroundImage: NetworkImage(
// //               widget.expert?.profileImage ??
// //                   // widget.expert?.profileImageUrl ??
// //                   'https://via.placeholder.com/150',
// //               // widget.expert["image"],
// //             ),
// //             radius: 40,
// //           ),
// //           SizedBox(width: 15),
// //           Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(user?.fullName ?? '',
// //                   // Text(widget.expert?.name ?? '',
// //                   // Text(widget.expert?.name ?? '',
// //                   // widget.expert["name"],
// //                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
// //               Text(user?.email ?? '',
// //                   // Text(widget.expert?.tags.firstOrNull ?? '',
// //                   style: TextStyle(fontSize: 16)),
// //               // Text(widget.expert["category"], style: TextStyle(fontSize: 16)),
// //             ],
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 2. 참여자 리스트**
// //   Widget _buildParticipantList() {
// //     return Container(
// //       height: 80,
// //       child: ListView(
// //         scrollDirection: Axis.horizontal,
// //         children: participants.map((user) {
// //           return Padding(
// //             padding: EdgeInsets.all(8.0),
// //             child: Chip(
// //               label: Text(user),
// //               avatar: CircleAvatar(child: Text(user[0])),
// //             ),
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }

// //   /// **🔹 3. 실시간 자막 표시**
// //   // Widget _buildSubtitleDisplay() {
// //   //   return Padding(
// //   //     padding: EdgeInsets.all(20),
// //   //     child: Container(
// //   //       padding: EdgeInsets.all(15),
// //   //       decoration: BoxDecoration(
// //   //           color: Colors.black87, borderRadius: BorderRadius.circular(10)),
// //   //       child:
// //   //           Text(subtitle, style: TextStyle(fontSize: 18, color: Colors.white)),
// //   //     ),
// //   //   );
// //   // }

// //   /// **🔹 4. 음성 모드 상태 변경**
// //   Widget _buildAudioControls() {
// //     return SwitchListTile(
// //       title: Text("음소거"),
// //       value: isMuted,
// //       onChanged: (value) => _toggleMute(),
// //     );
// //   }

// //   /// **🔹 5. 클럽하우스 스타일 버튼**
// //   Widget _buildCallButtons() {
// //     return ElevatedButton(
// //       onPressed: isInCall ? _leaveChannel : _joinChannel,
// //       child: Text(isInCall ? "통화 종료" : "통화 시작"),
// //     );
// //   }
// // }

// // class Expert {
// //   final int id; // 전문가 고유 ID
// //   final String name; // 전문가 이름
// //   final String category; // 전문가 분야
// //   final double rating; // 평점 (ex: 4.8)
// //   final String imageUrl; // 프로필 이미지 URL

// //   Expert({
// //     required this.id,
// //     required this.name,
// //     required this.category,
// //     required this.rating,
// //     required this.imageUrl,
// //   });

// //   /// **📌 JSON 데이터를 Dart 객체로 변환 (fromJson)**
// //   factory Expert.fromJson(Map<String, dynamic> json) {
// //     return Expert(
// //       id: json['id'],
// //       name: json['name'],
// //       category: json['category'],
// //       rating: (json['rating'] as num).toDouble(), // 정수/실수 변환
// //       imageUrl: json['image'] ?? 'https://via.placeholder.com/150', // 기본 이미지 설정
// //     );
// //   }

// //   /// **📌 Dart 객체를 JSON으로 변환 (toJson)**
// //   Map<String, dynamic> toJson() {
// //     return {
// //       'id': id,
// //       'name': name,
// //       'category': category,
// //       'rating': rating,
// //       'image': imageUrl,
// //     };
// //   }
// // }

// // class CoffeeChatScreen extends StatefulWidget {
// //   final Map<String, dynamic> expert; // 선택한 전문가 정보

// //   CoffeeChatScreen({required this.expert});

// //   @override
// //   _CoffeeChatScreenState createState() => _CoffeeChatScreenState();
// // }

// // class _CoffeeChatScreenState extends State<CoffeeChatScreen> {
// //   bool isInCall = false;
// //   bool isMuted = false;
// //   late RtcEngine _engine;
// //   String subtitle = ""; // 실시간 자막

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initAgora();
// //   }

// //   /// **🔹 1. 아고라 SDK 초기화**
// //   Future<void> _initAgora() async {
// //     await [Permission.microphone].request(); // 마이크 권한 요청

// //     _engine = createAgoraRtcEngine();
// //     Logger().d("Agora Engine Created Successfully");
// //     await _engine.initialize(const RtcEngineContext(appId: agoraAppId));
// //     await _engine.enableAudio();
// //     await _engine
// //         .setChannelProfile(ChannelProfileType.channelProfileCommunication);

// //     // 음성 데이터 처리 리스너 등록
// //     _engine.registerEventHandler(
// //       RtcEngineEventHandler(
// //         onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
// //           setState(() => isInCall = true);
// //           startTranscription(); // 통화 시작 후 자막 기능 활성화
// //         },
// //         onLeaveChannel: (RtcConnection connection, RtcStats stats) {
// //           setState(() => isInCall = false);
// //           stopTranscription(); // 통화 종료 시 자막 기능 비활성화
// //         },
// //         onStreamMessage: (RtcConnection connection, int uid, int streamId,
// //             Uint8List message, int messageType, int messageSize) {
// //           _processTranscriptionData(message);
// //         },
// //       ),
// //     );
// //   }

// //   /// **🔹 2. 아고라 채널 입장**
// //   Future<void> _joinChannel() async {
// //     await _engine.joinChannel(
// //         token: "",
// //         channelId: channelName,
// //         uid: 0,
// //         options: const ChannelMediaOptions());
// //   }

// //   /// **🔹 3. 아고라 채널 퇴장**
// //   Future<void> _leaveChannel() async {
// //     await _engine.leaveChannel();
// //   }

// //   /// **🔹 4. 음소거 토글**
// //   void _toggleMute() {
// //     setState(() => isMuted = !isMuted);
// //     _engine.muteLocalAudioStream(isMuted);
// //   }

// //   /// **🔹 5. 실시간 자막 변환 시작**
// //   Future<void> startTranscription() async {
// //     final response = await http
// //         .post(Uri.parse('$serverUrl/start-transcribing/$channelName'));
// //     if (response.statusCode == 200) {
// //       print('Transcription Started');
// //       taskId = jsonDecode(response.body)['taskId'];
// //       builderToken = jsonDecode(response.body)['builderToken'];
// //     } else {
// //       print('Transcription start failed: ${response.statusCode}');
// //     }
// //   }

// //   /// **🔹 6. 실시간 자막 변환 종료**
// //   Future<void> stopTranscription() async {
// //     if (taskId == null || builderToken == null) return;
// //     final response = await http
// //         .post(Uri.parse('$serverUrl/stop-transcribing/$taskId/$builderToken'));
// //     if (response.statusCode == 200) {
// //       print('Transcription Stopped');
// //     } else {
// //       print('Transcription stop failed: ${response.statusCode}');
// //     }
// //   }

// //   /// **🔹 7. 실시간 자막 데이터 처리**
// //   void _processTranscriptionData(Uint8List message) {
// //     Message text = Message.fromBuffer(message);
// //     setState(() {
// //       subtitle = text.words.map((word) => word.text).join(" ");
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _leaveChannel();
// //     stopTranscription();
// //     _engine.release();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("☕ ${widget.expert["name"]}님과 커피챗")),
// //       body: Column(
// //         children: [
// //           _buildSubtitleDisplay(), // 🔹 1. 실시간 자막 표시
// //           _buildCallButtons(), // 🔹 2. 통화 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 1. 실시간 자막 표시**
// //   Widget _buildSubtitleDisplay() {
// //     return Padding(
// //       padding: EdgeInsets.all(20),
// //       child: Container(
// //         padding: EdgeInsets.all(10),
// //         decoration: BoxDecoration(
// //             color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
// //         child: Text(subtitle,
// //             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //       ),
// //     );
// //   }

// //   /// **🔹 2. 통화 버튼**
// //   Widget _buildCallButtons() {
// //     return Column(
// //       children: [
// //         ElevatedButton(
// //           onPressed: isInCall ? _leaveChannel : _joinChannel,
// //           child: Text(isInCall ? "통화 종료" : "통화 시작"),
// //         ),
// //         if (isInCall)
// //           IconButton(
// //             icon: Icon(isMuted ? Icons.mic_off : Icons.mic),
// //             onPressed: _toggleMute,
// //           ),
// //       ],
// //     );
// //   }
// // }

// // class CoffeeChatScreen extends StatefulWidget {
// //   final Map<String, dynamic> expert; // 선택한 전문가 정보

// //   CoffeeChatScreen({required this.expert});

// //   @override
// //   _CoffeeChatScreenState createState() => _CoffeeChatScreenState();
// // }

// // class _CoffeeChatScreenState extends State<CoffeeChatScreen> {
// //   List<Map<String, String>> messages = [];
// //   TextEditingController messageController = TextEditingController();
// //   String chatStatus = "요청 중"; // 요청 상태
// //   bool isInCall = false; // 통화 중 여부
// //   bool isMuted = false; // 음소거 여부
// //   late RtcEngine _engine; // 아고라 엔진

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initAgora(); // 아고라 SDK 초기화
// //   }

// //   /// **🔹 1. 아고라 SDK 초기화**
// //   Future<void> _initAgora() async {
// //     await [Permission.microphone].request(); // 마이크 권한 요청

// //     _engine = createAgoraRtcEngine(); // 아고라 엔진 생성
// //     await _engine.initialize(const RtcEngineContext(appId: agoraAppId));

// //     // 오디오 모드 설정
// //     await _engine.enableAudio();
// //     await _engine
// //         .setChannelProfile(ChannelProfileType.channelProfileCommunication);

// //     // 리스너 추가
// //     _engine.registerEventHandler(
// //       RtcEngineEventHandler(
// //         onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
// //           setState(() {
// //             isInCall = true;
// //           });
// //         },
// //         onUserOffline: (RtcConnection connection, int remoteUid,
// //             UserOfflineReasonType reason) {
// //           setState(() {
// //             isInCall = false;
// //           });
// //         },
// //       ),
// //     );
// //   }

// //   /// **🔹 2. 아고라 채널 입장**
// //   Future<void> _joinChannel() async {
// //     await _engine.joinChannel(
// //       token: token,
// //       channelId: channelName,
// //       uid: 0,
// //       options: const ChannelMediaOptions(),
// //     );
// //   }

// //   /// **🔹 3. 아고라 채널 퇴장**
// //   Future<void> _leaveChannel() async {
// //     await _engine.leaveChannel();
// //     setState(() {
// //       isInCall = false;
// //     });
// //   }

// //   /// **🔹 4. 음소거 토글**
// //   void _toggleMute() {
// //     setState(() {
// //       isMuted = !isMuted;
// //     });
// //     _engine.muteLocalAudioStream(isMuted);
// //   }

// //   @override
// //   void dispose() {
// //     _engine.release();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("☕ ${widget.expert["name"]}님과 커피챗")),
// //       body: Column(
// //         children: [
// //           _buildChatStatus(), // 🔹 1. 요청 상태
// //           _buildChatMessages(), // 🔹 2. 채팅
// //           _buildChatInput(), // 🔹 3. 메시지 입력창
// //           if (chatStatus == "승인됨") _buildCallButtons(), // 🔹 4. 통화 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 1. 요청 상태 UI**
// //   Widget _buildChatStatus() {
// //     return Container(
// //       padding: EdgeInsets.all(10),
// //       color: chatStatus == "승인됨" ? Colors.green[100] : Colors.orange[100],
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Text("상태: $chatStatus",
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //           if (chatStatus == "요청 중")
// //             ElevatedButton(
// //               onPressed: () {
// //                 setState(() {
// //                   chatStatus = "승인됨";
// //                 });
// //               },
// //               child: Text("요청 승인"),
// //             ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 2. 채팅 UI**
// //   Widget _buildChatMessages() {
// //     return Expanded(
// //       child: ListView.builder(
// //         itemCount: messages.length,
// //         itemBuilder: (context, index) {
// //           return _buildChatBubble(
// //               messages[index]["message"]!, messages[index]["sender"]!);
// //         },
// //       ),
// //     );
// //   }

// //   Widget _buildChatBubble(String message, String sender) {
// //     bool isUser = sender == "user";
// //     return Align(
// //       alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
// //       child: Container(
// //         padding: EdgeInsets.all(10),
// //         margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
// //         decoration: BoxDecoration(
// //           color: isUser ? Colors.blue[200] : Colors.grey[300],
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         child: Text(message, style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// **🔹 3. 메시지 입력 UI**
// //   Widget _buildChatInput() {
// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: TextField(
// //               controller: messageController,
// //               decoration: InputDecoration(
// //                 hintText: "메시지 입력...",
// //                 border:
// //                     OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 10),
// //           IconButton(
// //             icon: Icon(Icons.send, color: Colors.blue),
// //             onPressed: () {
// //               setState(() {
// //                 messages
// //                     .add({"message": messageController.text, "sender": "user"});
// //                 messageController.clear();
// //               });
// //             },
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **🔹 4. 통화 버튼 UI**
// //   Widget _buildCallButtons() {
// //     return Column(
// //       children: [
// //         ElevatedButton(
// //           onPressed: isInCall ? _leaveChannel : _joinChannel,
// //           child: Text(isInCall ? "통화 종료" : "통화 시작"),
// //         ),
// //         if (isInCall)
// //           IconButton(
// //             icon: Icon(isMuted ? Icons.mic_off : Icons.mic),
// //             onPressed: _toggleMute,
// //           ),
// //       ],
// //     );
// //   }
// // }

// // class CoffeeChatScreen extends StatefulWidget {
// //   final Map<String, dynamic> expert; // 선택한 전문가 정보

// //   CoffeeChatScreen({required this.expert});

// //   @override
// //   _CoffeeChatScreenState createState() => _CoffeeChatScreenState();
// // }

// // class _CoffeeChatScreenState extends State<CoffeeChatScreen> {
// //   List<Map<String, String>> messages = []; // 채팅 메시지 저장
// //   TextEditingController messageController = TextEditingController();
// //   String chatStatus = "요청 중"; // 현재 상태 ("요청 중", "승인됨", "완료됨")
// //   DateTime? selectedDate;
// //   TimeOfDay? selectedTime;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("☕ ${widget.expert["name"]}님과 커피챗")),
// //       body: Column(
// //         children: [
// //           _buildChatStatus(), // 🔹 1. 요청 상태 표시
// //           _buildChatMessages(), // 🔹 2. 채팅 메시지 리스트
// //           _buildChatInput(), // 🔹 3. 메시지 입력창
// //           _buildScheduleButton(), // 🔹 4. 일정 조율 기능
// //         ],
// //       ),
// //     );
// //   }

// //   /// 🔹 1. 요청 상태 표시 (채팅 진행 상황)
// //   Widget _buildChatStatus() {
// //     return Container(
// //       padding: EdgeInsets.all(10),
// //       color: chatStatus == "승인됨" ? Colors.green[100] : Colors.orange[100],
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Text("상태: $chatStatus",
// //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //           if (chatStatus == "요청 중")
// //             ElevatedButton(
// //               onPressed: () {
// //                 setState(() {
// //                   chatStatus = "승인됨"; // 승인됨 상태로 변경
// //                 });
// //               },
// //               child: Text("요청 승인"),
// //             ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 🔹 2. 채팅 메시지 리스트
// //   Widget _buildChatMessages() {
// //     return Expanded(
// //       child: ListView.builder(
// //         itemCount: messages.length,
// //         itemBuilder: (context, index) {
// //           return _buildChatBubble(
// //               messages[index]["message"]!, messages[index]["sender"]!);
// //         },
// //       ),
// //     );
// //   }

// //   Widget _buildChatBubble(String message, String sender) {
// //     bool isUser = sender == "user";
// //     return Align(
// //       alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
// //       child: Container(
// //         padding: EdgeInsets.all(10),
// //         margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
// //         decoration: BoxDecoration(
// //           color: isUser ? Colors.blue[200] : Colors.grey[300],
// //           borderRadius: BorderRadius.circular(10),
// //         ),
// //         child: Text(message, style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// 🔹 3. 메시지 입력창
// //   Widget _buildChatInput() {
// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: TextField(
// //               controller: messageController,
// //               decoration: InputDecoration(
// //                 hintText: "메시지 입력...",
// //                 border:
// //                     OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 10),
// //           IconButton(
// //             icon: Icon(Icons.send, color: Colors.blue),
// //             onPressed: () {
// //               setState(() {
// //                 messages
// //                     .add({"message": messageController.text, "sender": "user"});
// //                 messageController.clear();
// //               });
// //             },
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// 🔹 4. 일정 조율 기능
// //   Widget _buildScheduleButton() {
// //     return Padding(
// //       padding: EdgeInsets.all(10),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           if (selectedDate != null && selectedTime != null)
// //             Container(
// //               padding: EdgeInsets.all(10),
// //               decoration: BoxDecoration(
// //                   color: Colors.green[100],
// //                   borderRadius: BorderRadius.circular(10)),
// //               child: Text(
// //                 "📅 예약된 일정: ${selectedDate!.year}-${selectedDate!.month}-${selectedDate!.day} "
// //                 "${selectedTime!.hour}:${selectedTime!.minute}",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //             ),
// //           SizedBox(height: 10),
// //           ElevatedButton.icon(
// //             onPressed: () => _selectDateTime(context),
// //             icon: Icon(Icons.calendar_today),
// //             label: Text("일정 조율"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   /// **날짜 및 시간 선택 다이얼로그**
// //   Future<void> _selectDateTime(BuildContext context) async {
// //     DateTime? datePicked = await showDatePicker(
// //       context: context,
// //       initialDate: DateTime.now(),
// //       firstDate: DateTime.now(),
// //       lastDate: DateTime(DateTime.now().year + 1),
// //     );

// //     if (datePicked != null) {
// //       TimeOfDay? timePicked = await showTimePicker(
// //         context: context,
// //         initialTime: TimeOfDay.now(),
// //       );

// //       if (timePicked != null) {
// //         setState(() {
// //           selectedDate = datePicked;
// //           selectedTime = timePicked;
// //         });
// //       }
// //     }
// //   }
// // }
