// import 'dart:async';
// import 'dart:convert';
// import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:http/http.dart' as http;
// import 'package:lms_app/_legacy/_ideation/ui/data/agora/agora_service.dart';
// import 'package:logger/logger.dart';
// import 'package:lms_app/_chukchuk/util/constant.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/service/agora_service.dart'; // ✅ AgoraService 가져오기

// class RecordingService {
//   final String _agoraBaseUrl =
//       "https://api.agora.io/v1/apps/${Constants.agoraAppId}";
//   final String _customerId = Constants.customerId;
//   // agoraAppId;
//   final String _customerCertificate = Constants.certKey;
//   // Constants.agoraToken;
//   final AgoraService _agoraService; // ✅ AgoraService 주입

//   RecordingService(this._agoraService); // ✅ AgoraService를 생성자에서 받도록 설정

//   final supabase = Supabase.instance.client;

//   Timer? _recordingStatusTimer;

//   void startRecordingStatusListener(String resourceId, String sid) {
//     // 5초마다 녹음 상태를 확인하는 Timer 시작
//     _recordingStatusTimer = Timer.periodic(Duration(seconds: 5), (timer) async {
//       bool isRecording = await queryRecordingStatus(resourceId, sid);
//       if (!isRecording) {
//         Logger().i("🔴 녹음 중지 감지됨!");
//         stopRecordingStatusListener(); // 리스너 중지
//       }
//     });
//   }

//   void stopRecordingStatusListener() {
//     _recordingStatusTimer?.cancel();
//     Logger().i("✅ 녹음 상태 리스너 중지됨.");
//   }

//   Future<bool> queryRecordingStatus(String resourceId, String sid) async {
//     final url =
//         "https://api.agora.io/v1/apps/${Constants.agoraAppId}/cloud_recording/resourceid/$resourceId/sid/$sid/mode/mix/query";

//     final response = await http.get(
//       Uri.parse(url),
//       headers: {
//         "Content-Type": "application/json",
//         "Authorization":
//             "Basic ${base64Encode(utf8.encode('${Constants.customerId}:${Constants.certKey}'))}",
//       },
//     );

//     if (response.statusCode == 200) {
//       final responseBody = jsonDecode(response.body);
//       Logger().i("✅ 녹음 상태 조회 성공: ${responseBody}");

//       // 녹음이 종료된 경우 false 반환
//       return responseBody['serverResponse']['status'] == 1; // 1이면 녹음 중, 0이면 종료됨
//     } else {
//       Logger().e("❌ 녹음 상태 조회 실패: ${response.body}");
//       return false;
//     }
//   }

//   /// **🔹 Agora Cloud Recording 시작**
//   Future<String?> startRecording(String channelName, String uid) async {
//     // await _agoraService.joinChannel(channelName); // ✅ 음성 채널 입장

//     final cname = channelName;
//     //  "coffee_chat_room";
//     // channelName.split('-')[0];

//     Logger().i(
//       "✅ 녹음 시작: $cname 키: $_customerId, $_customerCertificate",
//       // "✅ 녹음 시작: $channelName 키: $_customerId, $_customerCertificate",
//     );

//     final url = "$_agoraBaseUrl/cloud_recording/acquire";
//     final response = await http.post(
//       Uri.parse(url),
//       headers: {
//         "Content-Type": "application/json",
//         "Authorization":
//             "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
//       },
//       body: jsonEncode({
//         "cname": cname,
//         // channelName,
//         "uid": uid,
//         // "0", // 🔹 Agora Cloud Recording은 uid=0 사용
//         "clientRequest": {},
//       }),
//     );

//     if (response.statusCode == 200) {
//       final responseBody = jsonDecode(response.body);
//       String resourceId = responseBody["resourceId"];
//       Logger().i("✅ 녹음 리소스 ID 획득: $resourceId");
//       // startRecordingSession(channelName, resourceId, uid);
//       return resourceId;
//       // return startRecordingSession(channelName, resourceId, uid);
//     } else {
//       Logger().e("❌ 녹음 리소스 획득 실패: ${response.body}");
//       return null;
//     }
//   }

//   Future<String?> startRecordingSession(
//       String channelName, String resourceId, String uid) async {
//     // _agoraService.engine?.startAudioRecording(AudioRecordingConfiguration(
//     //   filePath: 'recordings/$channelName-${DateTime.now().millisecondsSinceEpoch}.m4a',
//     //   quality: AudioRecordingQuality.High,
//     //   recordingChannel: AudioRecordingChannel.Channel0,
//     // ));
//     final cname = channelName;
//     //  channelName.split('-')[0];
//     Logger().i("✅ 녹음 세션 시작: $cname, $resourceId");
//     final url =
//         "$_agoraBaseUrl/cloud_recording/resourceid/$resourceId/mode/mix/start";
//     // final url = "$_agoraBaseUrl/cloud_recording/start";

//     final response = await http.post(
//       Uri.parse(url),
//       headers: {
//         "Content-Type": "application/json",
//         "Authorization":
//             "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
//       },
//       body: jsonEncode({
//         // "resourceId": resourceId,
//         "mode": "mix",
//         "cname": cname,
//         // 'coffee_chat_room',
//         // channelName,
//         "uid": uid,
//         // "527841",
//         // "123",
//         // "0",
//         "clientRequest": {
//           "token": Constants.agoraToken,
//           "recordingConfig": {
//             // "subscribeVideoUids": ["123", "456"], // ✅ 구독할 UID 설정
//             // "subscribeAudioUids": ["123", "456"],
//             "channelType": 1,
//             "streamTypes": 2,
//             "audioProfile": 1,
//             "maxIdleTime": 30,
//             "transcodingConfig": {
//               "width": 1280,
//               "height": 720,
//               "bitrate": 1500,
//               "fps": 15,
//               "mixedVideoLayout": 1
//             }
//           },
//           "storageConfig": {
//             "vendor": 1,
//             // 6, // 🔹 Supabase Storage 사용
//             "region": 11,
//             // 0,
//             "bucket": "agora_recordings",
//             "accessKey": Constants.agoraStorageAccessKey,
//             // anonKey,
//             "secretKey": Constants.agoraStorageSecretKey,
//             // serviceRoleKey,
//             "fileNamePrefix": [
//               "recordings",
//               "coffeechat",
//               // cname
//               // channelName,
//             ] // ✅ 파일명 접두어 수정
//           }
//           // "storageConfig": {
//           //   "vendor": 6, // 🔹 Supabase Storage 사용
//           //   "region": 0,
//           //   "bucket": "agora-recordings",
//           //   "accessKey": Constants.anonKey,
//           //   "secretKey": Constants.serviceRoleKey,
//           //   "fileNamePrefix": ["coffeechat", channelName]
//           // }
//         }
//       }),
//     );

//     Logger().i("✅ 녹음 세션 시작: ${response.statusCode}");

//     if (response.statusCode == 200) {
//       final responseBody = jsonDecode(response.body);
//       Logger().i("✅ 녹음 세션 시작: ${responseBody}");
//       String sid = responseBody["sid"];
//       Logger().i("✅ Agora Cloud Recording 시작됨, SID: $sid");
//       return sid;
//     } else {
//       Logger().e("❌ Agora Cloud Recording 시작 실패: ${response.body}");
//       return null;
//     }
//   }

//   /// **🔹 Agora Cloud Recording 상태 확인**
//   // Future<bool> queryRecordingStatus(String resourceId, String sid) async {
//   //   final url =
//   //       "$_agoraBaseUrl/cloud_recording/resourceid/$resourceId/sid/$sid/mode/mix/query";

//   //   final response = await http.get(
//   //     Uri.parse(url),
//   //     headers: {
//   //       "Content-Type": "application/json",
//   //       "Authorization":
//   //           "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
//   //     },
//   //   );

//   //   if (response.statusCode == 200) {
//   //     Logger().i("✅ 녹음 상태 조회 성공: ${response.body}");
//   //     return true;
//   //   } else {
//   //     Logger().e("❌ 녹음 상태 조회 실패: ${response.body}");
//   //     return false;
//   //   }
//   // }

//   /// **🔹 새로운 Agora Cloud Recording 리소스 ID 획득**
//   Future<String?> acquireResourceId(String channelName) async {
//     final url = "$_agoraBaseUrl/cloud_recording/acquire";

//     final response = await http.post(
//       Uri.parse(url),
//       headers: {
//         "Content-Type": "application/json",
//         "Authorization":
//             "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
//       },
//       body: jsonEncode({
//         "cname": channelName,
//         "uid": "0",
//         "clientRequest": {},
//       }),
//     );

//     if (response.statusCode == 200) {
//       final responseBody = jsonDecode(response.body);
//       String resourceId = responseBody["resourceId"];
//       Logger().i("✅ 새 리소스 ID 획득: $resourceId");
//       return resourceId;
//     } else {
//       Logger().e("❌ 리소스 ID 획득 실패: ${response.body}");
//       return null;
//     }
//   }

//   /// **🔹 Agora Cloud Recording 중지**
//   Future<void> stopRecording(
//       String channelName, String resourceId, String sid, String uid) async {
//     Logger().i("✅ 녹음 중지 요청: $channelName, $resourceId, $sid, $uid");

//     // 🔍 먼저 녹음 상태 확인
//     final status = await queryRecordingStatus(resourceId, sid);
//     if (!status) {
//       Logger().e("❌ 녹음 중지 실패: 녹음 상태 확인 실패");
//       return;
//     }

//     // ✅ Agora 문서에 따른 올바른 API 경로
//     final url =
//         "$_agoraBaseUrl/cloud_recording/resourceid/$resourceId/sid/$sid/mode/mix/stop";

//     final response = await http.post(
//       Uri.parse(url),
//       headers: {
//         "Content-Type": "application/json",
//         "Authorization":
//             "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
//       },
//       body: jsonEncode({"cname": channelName, "uid": uid, "clientRequest": {}}),
//     );

//     Logger().i("✅ 녹음 중지 응답 코드: ${response.statusCode}");

//     if (response.statusCode == 200) {
//       Logger().i("✅ 녹음 중지 완료");
//       await _agoraService.leaveChannel(); // ✅ 녹음 중지 후 음성 채널 퇴장
//     } else {
//       Logger().e("❌ 녹음 중지 실패: ${response.body}");
//     }
//   }

//   // Future<void> stopRecording(
//   //     String channelName, String resourceId, String sid, String uid) async {
//   //   Logger().i("✅ 녹음 중지: $channelName, $resourceId, $sid, $uid");
//   //   final url =
//   //       "$_agoraBaseUrl/cloud_recording/resourceid/$resourceId/sid/$sid/mode/mix/stop"; // ✅ 올바른 경로
//   //   // "$_agoraBaseUrl/cloud_recording/stop";
//   //   final response = await http.post(
//   //     Uri.parse(url),
//   //     headers: {
//   //       "Content-Type": "application/json",
//   //       "Authorization":
//   //           "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
//   //     },
//   //     body: jsonEncode({
//   //       // "resourceId": resourceId,
//   //       // "sid": sid,
//   //       // "mode": "mix",
//   //       "cname": channelName,
//   //       "uid": uid,
//   //       // "0",
//   //       "clientRequest": {}
//   //     }),
//   //   );

//   //   Logger().i("✅ 녹음 중지: ${response.statusCode}");

//   //   if (response.statusCode == 200) {
//   //     Logger().i("✅ 녹음 중지 완료");
//   //     await _agoraService.leaveChannel(); // ✅ 녹음 중지 후 음성 채널 퇴장
//   //   } else {
//   //     Logger().e("❌ 녹음 중지 실패: ${response.body}");
//   //   }
//   // }
// }

// // class RecordingService {
// //   final String _agoraBaseUrl =
// //       "https://api.agora.io/v1/apps/${Constants.agoraAppId}";
// //   final String _customerId = Constants.agoraAppId;
// //   // agoraCustomerId;
// //   final String _customerCertificate = Constants.agoraToken;
// //   // agoraCustomerCertificate;

// //   /// **🔹 Agora Cloud Recording 시작**
// //   Future<String?> startRecording(String channelName) async {
// //     final url = "$_agoraBaseUrl/cloud_recording/acquire";
// //     final response = await http.post(
// //       Uri.parse(url),
// //       headers: {
// //         "Content-Type": "application/json",
// //         "Authorization":
// //             "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
// //       },
// //       body: jsonEncode({
// //         "cname": channelName,
// //         "uid": "0", // 🔹 Agora Cloud Recording은 uid=0 사용
// //         "clientRequest": {},
// //       }),
// //     );

// //     if (response.statusCode == 200) {
// //       final responseBody = jsonDecode(response.body);
// //       String resourceId = responseBody["resourceId"];
// //       Logger().i("✅ 녹음 리소스 ID 획득: $resourceId");

// //       return startRecordingSession(channelName, resourceId);
// //     } else {
// //       Logger().e("❌ 녹음 리소스 획득 실패: ${response.body}");
// //       return null;
// //     }
// //   }

// //   final supabase = Supabase.instance.client;

// //   Future<String?> getSupabasePresignedUrl(String filePath) async {
// //     final response = await supabase.storage
// //         .from('agora-recordings')
// //         .createSignedUrl(filePath, 60 * 60 * 24); // 24시간 유효한 URL

// //     return response;
// //   }

// //   Future<String?> startRecordingSession(
// //       String channelName, String resourceId) async {
// //     // 🔹 Supabase에 저장할 파일 경로 생성
// //     String fileName =
// //         "recordings/$channelName-${DateTime.now().millisecondsSinceEpoch}.mp4";

// //     // 🔹 Supabase Presigned URL 가져오기
// //     String? presignedUrl = await getSupabasePresignedUrl(fileName);
// //     if (presignedUrl == null) {
// //       Logger().e("❌ Supabase Presigned URL 생성 실패");
// //       return null;
// //     }

// //     final url = "$_agoraBaseUrl/cloud_recording/start";
// //     final response = await http.post(
// //       Uri.parse(url),
// //       headers: {
// //         "Content-Type": "application/json",
// //         "Authorization":
// //             "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
// //       },
// //       body: jsonEncode({
// //         "resourceId": resourceId,
// //         "mode": "mix",
// //         "cname": channelName,
// //         "uid": "0",
// //         "clientRequest": {
// //           "recordingConfig": {
// //             "channelType": 1,
// //             "streamTypes": 2,
// //             "audioProfile": 1,
// //             "maxIdleTime": 30,
// //             "transcodingConfig": {
// //               "width": 1280,
// //               "height": 720,
// //               "bitrate": 1500,
// //               "fps": 15,
// //               "mixedVideoLayout": 1
// //             }
// //           },
// //           "storageConfig": {
// //             "vendor": 6, // 🔹 Supabase Storage 사용
// //             "region": 0,
// //             "bucket": "agora-recordings",
// //             "accessKey": Constants.anonKey,
// //             "secretKey": Constants.serviceRoleKey,
// //             "fileNamePrefix": [presignedUrl] // 🔹 Supabase Presigned URL 사용
// //           }
// //         }
// //       }),
// //     );

// //     if (response.statusCode == 200) {
// //       final responseBody = jsonDecode(response.body);
// //       String sid = responseBody["sid"];
// //       Logger().i("✅ Agora Cloud Recording 시작됨, SID: $sid");
// //       return sid;
// //     } else {
// //       Logger().e("❌ Agora Cloud Recording 시작 실패: ${response.body}");
// //       return null;
// //     }
// //   }

// //   /// **🔹 Agora Cloud Recording 세션 시작**
// //   // Future<String?> _startRecordingSession(
// //   //     String channelName, String resourceId) async {
// //   //   final url = "$_agoraBaseUrl/cloud_recording/start";
// //   //   final response = await http.post(
// //   //     Uri.parse(url),
// //   //     headers: {
// //   //       "Content-Type": "application/json",
// //   //       "Authorization":
// //   //           "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
// //   //     },
// //   //     body: jsonEncode({
// //   //       "resourceId": resourceId,
// //   //       "mode": "mix", // 🔹 "mix": 하나의 오디오/비디오 파일로 합침
// //   //       "cname": channelName,
// //   //       "uid": "0",
// //   //       "clientRequest": {
// //   //         "recordingConfig": {
// //   //           "channelType": 1,
// //   //           "streamTypes": 2, // 🔹 오디오 & 비디오 녹음
// //   //           "audioProfile": 1,
// //   //           "maxIdleTime": 30,
// //   //           "transcodingConfig": {
// //   //             "width": 1280,
// //   //             "height": 720,
// //   //             "bitrate": 1500,
// //   //             "fps": 15,
// //   //             "mixedVideoLayout": 1
// //   //           }
// //   //         },
// //   //         "storageConfig": {
// //   //           "vendor": 1,
// //   //           "region": 6,
// //   //           "bucket": Constants.agoraStorageBucket,
// //   //           "accessKey": Constants.agoraStorageAccessKey,
// //   //           "secretKey": Constants.agoraStorageSecretKey,
// //   //           "fileNamePrefix": ["coffeechat", channelName]
// //   //         }
// //   //       }
// //   //     }),
// //   //   );

// //   //   if (response.statusCode == 200) {
// //   //     final responseBody = jsonDecode(response.body);
// //   //     String sid = responseBody["sid"];
// //   //     Logger().i("✅ Agora Cloud Recording 시작됨, SID: $sid");
// //   //     return sid;
// //   //   } else {
// //   //     Logger().e("❌ Agora Cloud Recording 시작 실패: ${response.body}");
// //   //     return null;
// //   //   }
// //   // }

// //   /// **🔹 Agora Cloud Recording 중지**
// //   Future<void> stopRecording(
// //       String channelName, String resourceId, String sid) async {
// //     final url = "$_agoraBaseUrl/cloud_recording/stop";
// //     final response = await http.post(
// //       Uri.parse(url),
// //       headers: {
// //         "Content-Type": "application/json",
// //         "Authorization":
// //             "Basic ${base64Encode(utf8.encode('$_customerId:$_customerCertificate'))}",
// //       },
// //       body: jsonEncode({
// //         "resourceId": resourceId,
// //         "sid": sid,
// //         "mode": "mix",
// //         "cname": channelName,
// //         "uid": "0",
// //         "clientRequest": {}
// //       }),
// //     );

// //     if (response.statusCode == 200) {
// //       Logger().i("✅ 녹음 중지 완료");
// //     } else {
// //       Logger().e("❌ 녹음 중지 실패: ${response.body}");
// //     }
// //   }
// // }
