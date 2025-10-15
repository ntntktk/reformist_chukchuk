// import 'dart:convert';
// import 'dart:async';
// import 'dart:typed_data';
// import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:logger/logger.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:lms_app/_chukchuk/util/constant.dart';

// class AgoraService {
//   RtcEngine? engine;
//   int? dataStreamId;

//   final _muteController = StreamController<bool>.broadcast();
//   final _speakerController = StreamController<bool>.broadcast();
//   final _activeSpeakerController = StreamController<int?>.broadcast();

//   Stream<bool> get muteStatusStream => _muteController.stream;
//   Stream<bool> get speakerStatusStream => _speakerController.stream;

//   bool _isMuted = false;
//   bool _isSpeakerOn = false;

//   final _remoteUserIds = <int>{}; // 현재 연결된 원격 유저 ID들
//   Set<int> get remoteUserIds => _remoteUserIds;

//   final _remoteUserStreamController = StreamController<Set<int>>.broadcast();
//   Stream<Set<int>> get remoteUserStream => _remoteUserStreamController.stream;

//   /// **🔹 UUID를 Agora UID로 변환 (1,000,000,000 ~ 2,000,000,000 범위)**
//   int convertUUIDToUID(String uuid, {bool isHost = false}) {
//     int hashValue = utf8.encode(uuid).fold(0, (a, b) => (a + b) % 999999999);
//     int baseUID = isHost ? 1000000000 : 2000000000; // 방송자와 청취자 구분 가능
//     return baseUID + hashValue;
//   }

//   int getConnectedUserCount() {
//     return 1 + _remoteUserIds.length; // 로컬 유저 1명 + 원격 유저 수
//   }

//   /// **🔹 Agora 초기화 (음성 채널 & STT 스트림 지원)**
//   Future<void> initialize() async {
//     try {
//       await [Permission.microphone].request();

//       engine = createAgoraRtcEngine();
//       if (engine == null) {
//         Logger().e("❌ Agora 엔진 초기화 실패");
//         return;
//       }

//       await engine!
//           .initialize(const RtcEngineContext(appId: Constants.agoraAppId));
//       await engine!.enableAudio();

//       // ✅ **현재 말하는 유저 감지 리스너 추가**
//       engine!.registerEventHandler(RtcEngineEventHandler(
//         onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
//           _remoteUserIds.add(remoteUid);
//           _remoteUserStreamController.add(_remoteUserIds);
//           Logger().i("👤 원격 유저 입장: $remoteUid");
//         },
//         onUserOffline: (RtcConnection connection, int remoteUid,
//             UserOfflineReasonType reason) {
//           _remoteUserIds.remove(remoteUid);
//           _remoteUserStreamController.add(_remoteUserIds);
//           Logger().i("🚪 원격 유저 퇴장: $remoteUid");
//         },
//         onAudioVolumeIndication: (RtcConnection connection,
//             List<AudioVolumeInfo> speakers, int speakerCount, int totalVolume) {
//           if (speakers.isNotEmpty) {
//             int? activeUid = speakers.first.uid;
//             _activeSpeakerController.add(activeUid);
//             Logger().i("🎤 현재 말하는 유저 UID: $activeUid");
//           }
//         },
//       ));

//       // ✅ iOS 기본 오디오 출력 -> 스피커 설정
//       await engine!.setDefaultAudioRouteToSpeakerphone(true);

//       // ✅ STT를 위한 데이터 스트림 생성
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

//       Logger().i("✅ Agora 엔진 초기화 완료" + DateTime.now().toString());
//     } catch (e, stackTrace) {
//       Logger().e("🚨 Agora 초기화 중 오류 발생: $e", error: e, stackTrace: stackTrace);
//     }
//   }

//   /// **🔹 음소거 토글**
//   Future<void> toggleMute() async {
//     if (engine == null) return;
//     _isMuted = !_isMuted;
//     await engine!.muteLocalAudioStream(_isMuted);
//     _muteController.add(_isMuted);
//     Logger().i("🔇 음소거 ${_isMuted ? "켜짐" : "꺼짐"}");
//   }

//   /// **🔹 스피커 토글**
//   Future<void> toggleSpeaker() async {
//     if (engine == null) {
//       Logger().e("❌ Agora 엔진이 초기화되지 않음");
//       return;
//     }
//     await Future.delayed(const Duration(seconds: 1)); // 🔹 안정성을 위한 딜레이 추가

//     // ✅ Agora 채널 입장 여부 확인
//     // ConnectionStateType connectionState = await engine!.getConnectionState();
//     // if (connectionState == ConnectionStateType.connectionStateDisconnected) {
//     //   Logger().e("❌ Agora 채널에 입장하지 않음");
//     //   return;
//     // }

//     _isSpeakerOn = !_isSpeakerOn;
//     await engine!.setEnableSpeakerphone(_isSpeakerOn);
//     _speakerController.add(_isSpeakerOn);

//     Logger().i("🔊 스피커 ${_isSpeakerOn ? "켜짐" : "꺼짐"}");
//   }

//   // Future<void> toggleSpeaker() async {
//   //   if (engine == null) return;
//   //   _isSpeakerOn = !_isSpeakerOn;
//   //   await engine!.setEnableSpeakerphone(_isSpeakerOn);
//   //   _speakerController.add(_isSpeakerOn);
//   //   Logger().i("🔊 스피커 ${_isSpeakerOn ? "켜짐" : "꺼짐"}");
//   // }

//   /// **🔹 Agora 채널 입장**
//   Future<void> joinChannel(String channelId, String uid) async {
//     if (engine == null) {
//       Logger().e("❌ Agora 엔진이 초기화되지 않음");
//       return;
//     }

//     await engine!.joinChannel(
//       token: Constants.agoraToken,
//       channelId: channelId,
//       // 'coffee_chat_room',
//       uid: int.parse(uid),
//       // 527841,
//       // 1,
//       // 0,
//       // DateTime.now().millisecondsSinceEpoch,
//       options: const ChannelMediaOptions(),
//     );

//     Logger().i("✅ Agora 채널 입장 완료: $channelId");
//   }

//   /// **🔹 Agora 채널 퇴장**
//   Future<void> leaveChannel() async {
//     if (engine == null) {
//       Logger().e("❌ Agora 엔진이 초기화되지 않음");
//       return;
//     }

//     await engine!.leaveChannel();
//     Logger().i("✅ Agora 채널 퇴장 완료");
//   }

//   /// **🔹 Agora 오디오 프레임 옵저버 등록 (STT용)**
//   Future<void> registerAudioFrameObserver(
//       Function(Uint8List) onAudioCaptured) async {
//     try {
//       if (engine == null) {
//         Logger().e("❌ Agora 엔진이 초기화되지 않음");
//         return;
//       }

//       Logger().i("🔹 Agora 오디오 프레임 옵저버 등록 시작");

//       engine!.registerAudioEncodedFrameObserver(
//         config: const AudioEncodedFrameObserverConfig(
//           postionType: AudioEncodedFrameObserverPosition
//               .audioEncodedFrameObserverPositionRecord,
//           encodingType: AudioEncodingType.audioEncodingTypeOpus16000Medium,
//         ),
//         observer: AudioEncodedFrameObserver(
//           onRecordAudioEncodedFrame:
//               (Uint8List data, int length, EncodedAudioFrameInfo info) {
//             if (data.isNotEmpty) {
//               onAudioCaptured(data);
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
// }

// // class AgoraService {
// //   RtcEngine? engine;

// //   /// **🔹 Agora 초기화 (음성 채널만)**
// //   Future<void> initialize() async {
// //     try {
// //       await [Permission.microphone].request();

// //       engine = createAgoraRtcEngine();
// //       if (engine == null) {
// //         Logger().e("❌ Agora 엔진 초기화 실패");
// //         return;
// //       }

// //       await engine!
// //           .initialize(const RtcEngineContext(appId: Constants.agoraAppId));
// //       await engine!.enableAudio();

// //       Logger().i("✅ Agora 엔진 초기화 완료");
// //     } catch (e, stackTrace) {
// //       Logger().e("🚨 Agora 초기화 중 오류 발생: $e", error: e, stackTrace: stackTrace);
// //     }
// //   }

// //   /// **🔹 Agora 채널 입장**
// //   Future<void> joinChannel(String channelId) async {
// //     if (engine == null) {
// //       Logger().e("❌ Agora 엔진이 초기화되지 않음");
// //       return;
// //     }

// //     await engine!.joinChannel(
// //       token: Constants.agoraToken,
// //       channelId: channelId,
// //       uid: DateTime.now().millisecondsSinceEpoch,
// //       options: const ChannelMediaOptions(),
// //     );

// //     Logger().i("✅ Agora 채널 입장 완료: $channelId");
// //   }

// //   /// **🔹 Agora 채널 퇴장**
// //   Future<void> leaveChannel() async {
// //     if (engine == null) {
// //       Logger().e("❌ Agora 엔진이 초기화되지 않음");
// //       return;
// //     }

// //     await engine!.leaveChannel();
// //     Logger().i("✅ Agora 채널 퇴장 완료");
// //   }
// // }
