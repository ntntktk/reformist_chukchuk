// import 'dart:async';
// import 'dart:typed_data';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/util/constant.dart';
// import 'package:logger/logger.dart';
// import 'dart:convert';
// import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:http/http.dart' as http;

// const String dagloApiToken = 'cMH0ixYoX0Fh73nAMWR1-r8o';
// const String dagloApiHost = 'https://apis.daglo.ai';

// class SttService {
//   RtcEngine? engine;
//   int? dataStreamId;
//   String? sessionId;
//   String? sessionToken;

//   /// **🔹 STT 텍스트 스트림 컨트롤러**
//   final StreamController<String> _sttStreamController =
//       StreamController.broadcast();

//   /// **🔹 STT 데이터 스트림**
//   Stream<String> get sttStream => _sttStreamController.stream;

//   /// **Agora & Daglo 초기화**
//   Future<void> initializeAgora() async {
//     try {
//       engine = createAgoraRtcEngine();
//       if (engine == null) {
//         Logger().e("❌ Agora 엔진 초기화 실패");
//         return;
//       }

//       await engine!
//           .initialize(const RtcEngineContext(appId: Constants.agoraAppId));
//       await engine!.enableAudio();

//       // ✅ Agora 데이터 스트림 생성 (STT 데이터 전송용)
//       dataStreamId = await engine!.createDataStream(
//         const DataStreamConfig(
//           ordered: false,
//           syncWithAudio: false,
//         ),
//       );

//       if (dataStreamId == null) {
//         Logger().e("❌ Agora 데이터 스트림 생성 실패");
//         return;
//       }

//       Logger().i('🔹 Agora 데이터 스트림 생성: $dataStreamId');

//       // ✅ Daglo 세션 토큰 발급
//       await _getDagloSessionToken();

//       // ✅ Agora 오디오 프레임 캡처 시작
//       // await _registerAudioFrameObserver();
//     } catch (e, stackTrace) {
//       Logger().e("🚨 Agora 초기화 중 오류 발생: $e", error: e, stackTrace: stackTrace);
//     }
//   }

//   // Future<void> initializeAgora() async {
//   //   engine = createAgoraRtcEngine();
//   //   // await RtcEngine.create('YOUR_AGORA_APP_ID');
//   //   await engine!.enableAudio();

//   //   // ✅ Agora 데이터 스트림 생성 (STT 데이터 전송용)
//   //   dataStreamId = await engine!.createDataStream(const DataStreamConfig(
//   //     ordered: false,
//   //     syncWithAudio: false,
//   //   ));

//   //   Logger().i('🔹 Agora 데이터 스트림 생성: $dataStreamId');

//   //   // ✅ Daglo 세션 토큰 발급
//   //   await _getDagloSessionToken();

//   //   // ✅ Agora 오디오 프레임 캡처 시작
//   //   await _registerAudioFrameObserver();
//   // }

//   /// **Daglo STT 세션 토큰 발급**
//   Future<void> _getDagloSessionToken() async {
//     final response = await http.get(
//       Uri.parse('$dagloApiHost/stt/v1/stream/sessionTokens'),
//       headers: {'Authorization': 'Bearer $dagloApiToken'},
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       sessionId = data['sessionId'];
//       sessionToken = data['sessionToken'];
//       print("🔹 Daglo STT 세션 생성 완료: $sessionId $sessionToken");

//       // 🔹 STT 데이터 스트림 연결
//       _listenToDagloStream();
//     } else {
//       print("❌ Daglo STT 세션 생성 실패");
//     }
//   }

//   /// **🔹 실시간 STT 데이터 수신**
//   void _listenToDagloStream() async {
//     if (sessionId == null || sessionToken == null) return;

//     final response = await http.get(
//       Uri.parse('$dagloApiHost/stt/v1/stream/sse/$sessionId'),
//       headers: {'Authorization': 'Bearer $sessionToken'},
//     );

//     Logger().i('🔹 Daglo STT 스트림 연결 시도 $sessionId $sessionToken');

//     if (response.statusCode == 200) {
//       final lines = response.body.split('\n');
//       for (var line in lines) {
//         if (line.isNotEmpty) {
//           final data = jsonDecode(line);
//           String transcript = data['sttResult']['transcript'];

//           Logger().i('🔹 Daglo 변환 텍스트: $transcript');

//           // 🔹 STT 스트림에 추가 (UI 업데이트를 위해)
//           _sttStreamController.add(transcript);
//         }
//       }
//     } else {
//       Logger().e("❌ Daglo STT 스트림 오류");
//     }
//   }

//   /// **🔹 STT 스트림 종료**
//   void dispose() {
//     _sttStreamController.close();
//   }

//   /// **Agora 오디오 프레임 캡처 & Daglo 전송 설정**
//   Future<void> _registerAudioFrameObserver() async {
//     try {
//       Logger().i("🔹 Agora 오디오 프레임 옵저버 등록 시작");

//       engine!.registerAudioEncodedFrameObserver(
//         config: const AudioEncodedFrameObserverConfig(
//           postionType: AudioEncodedFrameObserverPosition
//               .audioEncodedFrameObserverPositionRecord, // 녹음된 오디오 캡처
//           encodingType:
//               AudioEncodingType.audioEncodingTypeOpus16000Medium, // Opus 형식 인코딩
//         ),
//         observer: AudioEncodedFrameObserver(
//           onRecordAudioEncodedFrame:
//               (Uint8List data, int length, EncodedAudioFrameInfo info) {
//             Logger().i("🎤 Agora 오디오 프레임 캡처됨! 길이: $length bytes");

//             if (data.isNotEmpty) {
//               sendAudioStream(data);
//             } else {
//               Logger().w("⚠️ 캡처된 오디오 프레임이 비어 있음");
//             }
//           },
//         ),
//       );

//       Logger().i("✅ Agora 오디오 프레임 옵저버 등록 완료");
//     } catch (e) {
//       Logger().e("❌ Agora 오디오 프레임 옵저버 등록 실패: $e");
//     }
//   }

//   /// **오디오 데이터를 Daglo STT API로 전송**

//   Future<void> sendAudioStream(Uint8List audioData) async {
//     if (sessionId == null || sessionToken == null) {
//       Logger().w("⚠️ Daglo 세션이 설정되지 않음");
//       return;
//     }

//     try {
//       String base64Audio = base64Encode(audioData);
//       Logger().i("🎤 오디오 데이터 Base64 인코딩 완료 (길이: ${base64Audio.length} bytes)");

//       final response = await http.post(
//         Uri.parse('$dagloApiHost/stt/v1/stream/recognize'),
//         headers: {
//           'Authorization': 'Bearer $sessionToken',
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'sessionId': sessionId,
//           'channel': 0,
//           'file': base64Audio,
//         }),
//       );

//       if (response.statusCode == 200) {
//         Logger().i("✅ Daglo API 오디오 전송 성공");
//       } else {
//         Logger().e(
//             "❌ Daglo API 오디오 전송 실패: ${response.statusCode}, 응답: ${response.body}");
//       }
//     } catch (e) {
//       Logger().e("❌ Daglo STT 요청 중 오류 발생: $e");
//     }
//   }
//   // Future<void> sendAudioStream(Uint8List audioBuffer) async {
//   //   if (dataStreamId == null || sessionId == null || sessionToken == null)
//   //     return;

//   //   String base64Audio = base64Encode(audioBuffer);

//   //   final response = await http.post(
//   //     Uri.parse('$dagloApiHost/stt/v1/stream/recognize'),
//   //     headers: {
//   //       'Authorization': 'Bearer $sessionToken',
//   //       'Content-Type': 'application/json',
//   //     },
//   //     body: jsonEncode({
//   //       'sessionId': sessionId,
//   //       'channel': 0,
//   //       'file': base64Audio,
//   //     }),
//   //   );

//   //   if (response.statusCode == 200) {
//   //     print("🔹 Daglo API 음성 전송 성공");
//   //   } else {
//   //     print("❌ Daglo API 음성 전송 실패");
//   //   }
//   // }

//   /// **STT 변환된 텍스트를 실시간으로 가져오기**
//   Stream<String> getRealTimeTranscription() async* {
//     await _registerAudioFrameObserver();

//     Logger().i('🔹 Daglo STT 스트림 연결 시도 $sessionId $sessionToken');
//     if (sessionId == null || sessionToken == null) return;

//     final response = await http.get(
//       Uri.parse('$dagloApiHost/stt/v1/stream/sse/$sessionId'),
//       headers: {'Authorization': 'Bearer $sessionToken'},
//     );

//     if (response.statusCode == 200) {
//       final lines = response.body.split('\n');
//       Logger().i('🔹 Daglo STT 스트림 연결됨 ${lines.firstOrNull}');
//       for (var line in lines) {
//         if (line.isNotEmpty) {
//           Logger().i('🔹 Daglo STT 변환: $line');
//           final data = jsonDecode(line);
//           yield data['sttResult']['transcript'];
//         }
//       }
//     } else {
//       print("❌ Daglo STT 스트림 오류");
//     }
//   }

//   /// **🔹 Agora 채널 참여**
//   Future<void> joinAgoraChannel() async {
//     await engine!.joinChannel(
//         token: Constants.agoraToken,
//         channelId: "coffee_chat_room",
//         uid: DateTime.now().millisecondsSinceEpoch,
//         options: const ChannelMediaOptions());
//   }

//   /// **🔹 Agora 채널 나가기**
//   Future<void> leaveAgoraChannel() async {
//     await engine!.leaveChannel();
//   }
// }

// // class SttService {
// //   FlutterSoundRecorder? _recorder;
// //   io.Socket? socket;
// //   StreamController<Uint8List>? _audioStreamController;

// //   bool isRecording = false;

// //   // ✅ WebSocket 연결
// //   void connectWebSocket() {
// //     socket = io.io('http://localhost:3000', <String, dynamic>{
// //       'transports': ['websocket'],
// //     });

// //     socket!.on('connect', (_) => print('🔗 WebSocket 연결됨'));
// //     socket!.on('sttResult', (data) {
// //       print('🎤 실시간 변환된 텍스트: $data');
// //     });
// //   }

// //   // ✅ 녹음기 초기화
// //   Future<void> initRecorder() async {
// //     _recorder = FlutterSoundRecorder();
// //     await _recorder!.openRecorder();
// //   }

// //   // ✅ 마이크 오디오 실시간 스트리밍 시작
// //   Future<void> startRecording() async {
// //     if (_recorder == null) return;
// //     _audioStreamController = StreamController<Uint8List>();

// //     _audioStreamController!.stream.listen((audioData) {
// //       // 🔹 1. Base64로 인코딩 후 서버로 전송
// //       String base64Audio = base64Encode(audioData);
// //       socket!.emit('sendAudio', base64Audio);
// //     });

// //     isRecording = true;
// //     await _recorder!.startRecorder(
// //       toStream: _audioStreamController!.sink,
// //       codec: Codec.pcm16,
// //       sampleRate: 16000,
// //       numChannels: 1,
// //     );
// //   }

// //   // ✅ 녹음 종료
// //   Future<void> stopRecording() async {
// //     if (_recorder == null) return;
// //     isRecording = false;
// //     await _recorder!.stopRecorder();

// //     _audioStreamController?.close();
// //     _audioStreamController = null;
// //   }
// // }

// // class SttService {
// //   FlutterSoundRecorder? _recorder;
// //   io.Socket? socket;
// //   StreamController<Uint8List>? _audioStreamController; // 🔹 StreamController 생성
// //   bool isRecording = false;

// //   // ✅ WebSocket 연결
// //   void connectWebSocket() {
// //     socket = io.io('http://localhost:3000', <String, dynamic>{
// //       'transports': ['websocket'],
// //     });

// //     socket!.on('connect', (_) => print('🔗 WebSocket 연결됨'));
// //     socket!.on('sttResult', (data) {
// //       print('🎤 실시간 변환된 텍스트: $data');
// //     });
// //   }

// //   // ✅ 녹음기 초기화
// //   Future<void> initRecorder() async {
// //     _recorder = FlutterSoundRecorder();
// //     await _recorder!.openRecorder();
// //   }

// //   // ✅ 마이크 오디오 실시간 스트리밍 시작
// //   Future<void> startRecording() async {
// //     if (_recorder == null) return;
// //     _audioStreamController =
// //         StreamController<Uint8List>(); // 🔹 새로운 StreamController 생성

// //     // 🔹 스트림 데이터를 서버로 전송
// //     _audioStreamController!.stream.listen((audioData) {
// //       socket!.emit('sendAudio', audioData);
// //     });

// //     isRecording = true;
// //     await _recorder!.startRecorder(
// //       toStream: _audioStreamController!.sink, // 🔹 StreamSink 전달
// //       codec: Codec.pcm16, // Daglo API가 지원하는 16kHz PCM 포맷
// //       numChannels: 1,
// //       sampleRate: 16000,
// //     );
// //   }

// //   // ✅ 녹음 종료
// //   Future<void> stopRecording() async {
// //     if (_recorder == null) return;
// //     isRecording = false;
// //     await _recorder!.stopRecorder();

// //     _audioStreamController?.close(); // 🔹 StreamController 닫기
// //     _audioStreamController = null;
// //   }
// // }

// // class SttService {
// //   FlutterSoundRecorder? _recorder;
// //   io.Socket? socket;
// //   bool isRecording = false;

// //   // ✅ WebSocket 연결
// //   void connectWebSocket() {
// //     socket = io.io('http://localhost:3000', <String, dynamic>{
// //       'transports': ['websocket'],
// //     });

// //     socket!.on('connect', (_) => print('🔗 WebSocket 연결됨'));
// //     socket!.on('sttResult', (data) {
// //       print('🎤 실시간 변환된 텍스트: $data');
// //     });
// //   }

// //   // ✅ 녹음기 초기화
// //   Future<void> initRecorder() async {
// //     _recorder = FlutterSoundRecorder();
// //     await _recorder!.openRecorder();
// //   }

// //   // ✅ 마이크 오디오 실시간 스트리밍 시작
// //   Future<void> startRecording() async {
// //     if (_recorder == null) return;
// //     isRecording = true;
// //     await _recorder!.startRecorder(
// //       toStream: (data) {
// //         socket!.emit('sendAudio', data); // 🔹 WebSocket을 통해 서버로 전송
// //       },
// //       codec: Codec.pcm16, // Daglo API가 지원하는 16kHz PCM 포맷
// //       numChannels: 1,
// //       sampleRate: 16000,
// //     );
// //   }

// //   // ✅ 녹음 종료
// //   Future<void> stopRecording() async {
// //     if (_recorder == null) return;
// //     isRecording = false;
// //     await _recorder!.stopRecorder();
// //   }
// // }
