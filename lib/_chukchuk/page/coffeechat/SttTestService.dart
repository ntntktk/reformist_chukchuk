import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_storage/firebase_storage.dart';

class SttTestService {
  final String openaiApiKey;
  final String googleApiKey;
  final String dagloApiKey;

  SttTestService({
    required this.openaiApiKey,
    required this.googleApiKey,
    required this.dagloApiKey,
  });

  /// STT 요청 메인 함수
  Future<String> request({
    required String mode, // 'google', 'whisper', 'daglo'
    required Uint8List audioBytes,
  }) async {
    switch (mode) {
      case 'google':
        return await callGoogleLongStt(
          "gs://celping-b4b43.firebasestorage.app/구독자와 커피챗  _ 20대 디자이너들이 갖고있는 고민과 생각들 (AI, 팝업, 해외취업, 디ᄌ.mp3",
          // "https://firebasestorage.googleapis.com/v0/b/celping-b4b43.firebasestorage.app/o/%E1%84%80%E1%85%AE%E1%84%83%E1%85%A9%E1%86%A8%E1%84%8C%E1%85%A1%E1%84%8B%E1%85%AA%20%E1%84%8F%E1%85%A5%E1%84%91%E1%85%B5%E1%84%8E%E1%85%A2%E1%86%BA%20%20_%2020%E1%84%83%E1%85%A2%20%E1%84%83%E1%85%B5%E1%84%8C%E1%85%A1%E1%84%8B%E1%85%B5%E1%84%82%E1%85%A5%E1%84%83%E1%85%B3%E1%86%AF%E1%84%8B%E1%85%B5%20%E1%84%80%E1%85%A1%E1%86%BD%E1%84%80%E1%85%A9%E1%84%8B%E1%85%B5%E1%86%BB%E1%84%82%E1%85%B3%E1%86%AB%20%E1%84%80%E1%85%A9%E1%84%86%E1%85%B5%E1%86%AB%E1%84%80%E1%85%AA%20%E1%84%89%E1%85%A2%E1%86%BC%E1%84%80%E1%85%A1%E1%86%A8%E1%84%83%E1%85%B3%E1%86%AF%20(AI%2C%20%E1%84%91%E1%85%A1%E1%86%B8%E1%84%8B%E1%85%A5%E1%86%B8%2C%20%E1%84%92%E1%85%A2%E1%84%8B%E1%85%AC%E1%84%8E%E1%85%B1%E1%84%8B%E1%85%A5%E1%86%B8%2C%20%E1%84%83%E1%85%B5%E1%84%8C.mp3?alt=media&token=56d34193-3894-4dde-b509-ad3dd0e4dfba",
          // await uploadAudioToStorage(audioBytes),
          encoding: 'MP3',
        );
      // _callGoogleStt(audioBytes);
      case 'whisper':
        return await _callWhisperStt(audioBytes);
      case 'daglo':
        return await _callDagloLongAudioStt(audioBytes);
      // _callDagloStt(audioBytes);
      default:
        throw Exception("지원하지 않는 모드입니다.");
    }
  }

  /// ✅ Google Cloud Speech-to-Text (Long Running)
  Future<String> callGoogleLongStt(String gcsUri,
      {String encoding = 'MP3'}) async {
    final uri = Uri.parse(
      'https://speech.googleapis.com/v1/speech:longrunningrecognize?key=$googleApiKey',
    );

    final requestBody = jsonEncode({
      "config": {
        "encoding": encoding,
        "sampleRateHertz": 16000,
        "languageCode": "ko-KR",
      },
      "audio": {
        "uri": gcsUri,
      }
    });

    final startRes = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: requestBody,
    );

    if (startRes.statusCode != 200) {
      throw "❌ Google Long STT 요청 실패: ${startRes.body}";
    }

    final operationName = jsonDecode(startRes.body)['name'];
    Logger().i("🕒 Google Long STT 작업 시작: $operationName");

    final pollUri = Uri.parse(
      'https://speech.googleapis.com/v1/operations/$operationName?key=$googleApiKey',
    );

    const int maxTries = 20;
    const Duration interval = Duration(seconds: 3);

    for (int i = 0; i < maxTries; i++) {
      await Future.delayed(interval);

      final pollRes = await http.get(pollUri);

      if (pollRes.statusCode != 200) {
        throw "❌ Google Long STT Polling 실패: ${pollRes.body}";
      }

      final json = jsonDecode(pollRes.body);

      if (json['done'] == true) {
        final results = json['response']?['results'] as List<dynamic>?;
        final transcript = results
            ?.map((res) {
              return res['alternatives']?[0]?['transcript'] ?? '';
            })
            .join('\n')
            .trim();

        return transcript?.isNotEmpty == true ? transcript! : '⚠️ 인식된 텍스트 없음';
      }

      Logger().d("⌛ Google STT 변환 대기 중... (${(i + 1) * interval.inSeconds}s)");
    }

    throw '⏰ Google STT Polling 시간 초과 (${maxTries * interval.inSeconds}초)';
  }

  /// ✅ Google Cloud Speech-to-Text
  // Future<String> _callGoogleLongStt(String gcsUri,
  //     {String encoding = 'MP3'}) async {
  //   final uri = Uri.parse(
  //     'https://speech.googleapis.com/v1/speech:longrunningrecognize?key=$googleApiKey',
  //   );

  //   final requestBody = jsonEncode({
  //     "config": {
  //       "encoding": encoding,
  //       "sampleRateHertz": 16000,
  //       "languageCode": "ko-KR",
  //     },
  //     "audio": {
  //       "uri": gcsUri,
  //     }
  //   });

  //   final startRes = await http.post(
  //     uri,
  //     headers: {"Content-Type": "application/json"},
  //     body: requestBody,
  //   );

  //   if (startRes.statusCode != 200) {
  //     throw "❌ Google Long STT 요청 실패: ${startRes.body}";
  //   }

  //   final operationName = jsonDecode(startRes.body)['name'];
  //   Logger().i("🕒 Google Long STT 작업 시작: $operationName");

  //   // Polling (최대 1분)
  //   for (int i = 0; i < 12; i++) {
  //     await Future.delayed(const Duration(seconds: 5));

  //     final pollUri = Uri.parse(
  //       'https://speech.googleapis.com/v1/operations/$operationName?key=$googleApiKey',
  //     );
  //     final pollRes = await http.get(pollUri);

  //     if (pollRes.statusCode != 200) {
  //       throw "❌ Google Long STT Polling 실패: ${pollRes.body}";
  //     }

  //     final json = jsonDecode(pollRes.body);

  //     if (json['done'] == true) {
  //       final text = json['response']?['results']?[0]?['alternatives']?[0]
  //           ?['transcript'];
  //       return text ?? '⚠️ 인식된 텍스트 없음';
  //     }

  //     Logger().d("⌛ Google STT 변환 대기 중...");
  //   }

  //   throw '⏰ Google STT Polling 시간 초과';
  // }

  // Future<String> _callGoogleStt(Uint8List audioBytes,
  //     {String encoding = 'MP3'}) async {
  //   final uri = Uri.parse(
  //     'https://speech.googleapis.com/v1/speech:recognize?key=$googleApiKey',
  //   );

  //   final requestBody = jsonEncode({
  //     "config": {
  //       "encoding": encoding, // 🔸 실질적인 오디오 포맷 지정
  //       "sampleRateHertz": 16000, // 필요시 조정
  //       "languageCode": "ko-KR",
  //     },
  //     "audio": {
  //       "content": base64Encode(audioBytes),
  //     }
  //   });

  //   final res = await http.post(
  //     uri,
  //     headers: {"Content-Type": "application/json"},
  //     body: requestBody,
  //   );

  //   if (res.statusCode == 200) {
  //     final data = jsonDecode(res.body);
  //     final text = data["results"]?[0]?["alternatives"]?[0]?["transcript"];
  //     return text ?? "⚠️ 변환된 텍스트 없음";
  //   } else {
  //     throw "❌ Google 오류: ${res.body}";
  //   }
  // }

  Future<String> postProcessWhisperText({
    required String text,
    required String mode, // summary, keyword, transcript, qa, emotion
  }) async {
    final openAI = OpenAI.instance.build(
      token: openaiApiKey,
      baseOption: HttpSetup(receiveTimeout: const Duration(seconds: 10)),
      enableLog: true,
    );

    final systemPrompt = switch (mode) {
      'summary' => '다음 텍스트를 간결하게 요약해줘.',
      'keyword' => '다음 텍스트에서 중요한 키워드만 뽑아서 콤마로 구분해줘.',
      'transcript' => '다음 음성 텍스트를 회의록 형식으로 정리해줘. 시간 순서대로, 주제별로 묶어서 작성해줘.',
      'qa' => '아래 텍스트를 읽고, 질문과 답변 형태로 정리해줘. 자연스럽게 질문을 만들어도 좋아.',
      'emotion' => '아래 텍스트의 전반적인 감정을 분석하고, 긍정/부정/중립 중 어떤지 판단해줘. 감정을 설명도 추가해줘.',
      _ => '다음 텍스트를 간결하게 요약해줘.',
    };

    final request = ChatCompleteText(
      messages: [
        {'role': 'system', 'content': systemPrompt},
        {'role': 'user', 'content': text},
      ],
      model: mode == 'transcript' ? Gpt4ChatModel() : GptTurboChatModel(),
      maxToken: 1000,
    );

    final response = await openAI.onChatCompletion(request: request);
    return response?.choices.last.message?.content ?? "⚠️ 결과 없음";
  }

  //   final response = await openAI.onChatCompletion(request: request);
  //   return response?.choices.last.message?.content ?? "⚠️ 결과 없음";
  // }

  // Future<String> _callGoogleStt(Uint8List audioBytes) async {
  //   final uri = Uri.parse(
  //       'https://speech.googleapis.com/v1/speech:recognize?key=$googleApiKey');

  //   final requestBody = jsonEncode({
  //     "config": {
  //       "encoding": "LINEAR16", // 또는 'MP3', 'WEBM_OPUS'
  //       "sampleRateHertz": 16000,
  //       "languageCode": "ko-KR",
  //     },
  //     "audio": {
  //       "content": base64Encode(audioBytes),
  //     }
  //   });

  //   final res = await http.post(uri,
  //       headers: {"Content-Type": "application/json"}, body: requestBody);

  //   if (res.statusCode == 200) {
  //     final data = jsonDecode(res.body);
  //     final text = data["results"]?[0]?["alternatives"]?[0]?["transcript"];
  //     return text ?? "⚠️ 변환된 텍스트 없음";
  //   } else {
  //     throw "❌ Google 오류: ${res.body}";
  //   }
  // }

  /// ✅ Whisper (OpenAI)
  Future<String> _callWhisperStt(Uint8List audioBytes) async {
    final uri = Uri.parse('https://api.openai.com/v1/audio/transcriptions');

    final request = http.MultipartRequest('POST', uri)
      ..headers["Authorization"] = "Bearer $openaiApiKey"
      ..fields["model"] = "whisper-1"
      ..files.add(http.MultipartFile.fromBytes(
        'file',
        audioBytes,
        filename: 'audio.wav', // 실제로는 WAV 포맷이어야 함!
      ));

    final streamedRes = await request.send();
    final res = await http.Response.fromStream(streamedRes);

    if (res.statusCode == 200) {
      final data = jsonDecode(utf8.decode(res.bodyBytes));
      return data["text"] ?? "⚠️ 변환된 텍스트 없음";
    } else {
      throw "❌ Whisper 오류: ${res.body}";
    }
  }

  // Future<String> _callWhisperStt(Uint8List audioBytes) async {
  //   final uri = Uri.parse('https://api.openai.com/v1/audio/transcriptions');

  //   final request = http.MultipartRequest('POST', uri)
  //     ..headers["Authorization"] = "Bearer $openaiApiKey"
  //     ..fields["model"] = "whisper-1"
  //     ..files.add(http.MultipartFile.fromBytes(
  //       'file',
  //       audioBytes,
  //       filename: 'audio.mp3',
  //       // 'audio.wav',
  //     ));

  //   final streamedRes = await request.send();
  //   final res = await http.Response.fromStream(streamedRes);

  //   if (res.statusCode == 200) {
  //     final data = jsonDecode(res.body);
  //     return data["text"] ?? "⚠️ 변환된 텍스트 없음";
  //   } else {
  //     throw "❌ Whisper 오류: ${res.body}";
  //   }
  // }

  final supabase = Supabase.instance.client; // 이렇게 정의해야 해!

  Future<String> uploadAudioToFirebaseStorage(Uint8List audioBytes) async {
    final bucketName = 'celping-b4b43.firebasestorage.app'; // ✅ 실제 GCS 버킷 이름
    //  'celping-b4b43.appspot.com'; // ✅ 실제 GCS 버킷 이름
    final customBucket = FirebaseStorage.instanceFor(bucket: bucketName);
    final fileName =
        'stt_uploads/audio_${DateTime.now().millisecondsSinceEpoch}.mp3';

    final ref = customBucket.ref(fileName);

    try {
      final uploadTask = await ref.putData(
        audioBytes,
        SettableMetadata(contentType: 'audio/mpeg'),
      );

      // ✅ GCS 경로 반환
      return 'gs://$bucketName/$fileName';
    } catch (e) {
      throw "❌ Firebase 업로드 실패: $e";
    }
  }

  // Future<String> uploadAudioToFirebaseStorage(Uint8List audioBytes) async {
  //   final fileName = 'audio_${DateTime.now().millisecondsSinceEpoch}.mp3';
  //   final storageRef =
  //       FirebaseStorage.instance.ref().child('stt_uploads/$fileName');

  //   try {
  //     final uploadTask = await storageRef.putData(
  //       audioBytes,
  //       SettableMetadata(contentType: 'audio/mpeg'),
  //     );

  //     final fullPath = uploadTask.ref.fullPath;
  //     final bucket =
  //         FirebaseStorage.instance.bucket; // 예: celping-b4b43.appspot.com

  //     // ✅ GCS URI 형태로 반환
  //     return 'gs://$bucket/$fullPath';
  //   } catch (e) {
  //     throw "❌ Firebase 업로드 실패: $e";
  //   }
  // }

  Future<String> uploadAudioToStorage(Uint8List audioBytes) async {
    final fileName = 'audio_${DateTime.now().millisecondsSinceEpoch}.mp3';

    final res = await supabase.storage.from('agora_recordings').uploadBinary(
          fileName,
          audioBytes,
          fileOptions: const FileOptions(contentType: 'audio/mpeg'),
        );
    if (res.isEmpty) {
      throw "❌ 업로드 실패: ";
    }
    // if (res.error != null) {
    //   throw "🎵 업로드 실패: ${res.error!.message}";
    // }

    // 퍼블릭 링크 생성 (혹은 signedUrl)
    return supabase.storage.from('agora_recordings').getPublicUrl(fileName);
  }

  Future<String> uploadAudioToFirebaseStorageForDaglo(
      Uint8List audioBytes) async {
    final fileName = 'daglo_audio_${DateTime.now().millisecondsSinceEpoch}.mp3';
    final ref = FirebaseStorage.instance.ref().child(fileName);

    try {
      final task = await ref.putData(
          audioBytes, SettableMetadata(contentType: 'audio/mpeg'));

      // Firebase download URL 반환 (Daglo에서 사용 가능)
      final downloadUrl = await task.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw "❌ Firebase 업로드 실패: $e";
    }
  }

  Future<String> _callDagloLongAudioStt(Uint8List audioBytes) async {
    // 🔸 1. Firebase Storage에 업로드 → 다운로드 URL 획득
    final audioUrl = await uploadAudioToFirebaseStorageForDaglo(audioBytes);
    Logger().i("📤 Firebase Upload 완료 → Daglo 전달 URL: $audioUrl");

    // 🔸 2. Daglo 요청
    final res = await http.post(
      Uri.parse('https://apis.daglo.ai/stt/v1/async/transcripts'),
      headers: {
        'Authorization': 'Bearer $dagloApiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "audio": {
          "source": {
            "url": audioUrl,
          }
        }
      }),
    );

    if (res.statusCode != 200) {
      throw "❌ Daglo 업로드 실패: ${res.body}";
    }

    final rid = jsonDecode(res.body)['rid'];

    // 🔄 3. Polling
    for (int i = 0; i < 12; i++) {
      await Future.delayed(const Duration(seconds: 5));
      final pollRes = await http.get(
        Uri.parse('https://apis.daglo.ai/stt/v1/async/transcripts/$rid'),
        headers: {'Authorization': 'Bearer $dagloApiKey'},
      );

      final json = jsonDecode(pollRes.body);
      final status = json['status'];

      if (status == 'transcribed') {
        return json['sttResults']?[0]?['transcript'] ?? "⚠️ 변환된 텍스트 없음";
      } else {
        Logger().d("⌛ Daglo STT 대기 중: $status");
      }
    }

    throw "⏰ Daglo 변환 시간 초과 (60초)";
  }

  /// ✅ Daglo
  // Future<String> _callDagloLongAudioStt(Uint8List audioBytes) async {
  //   // 🔹 1. 먼저 audioBytes를 업로드할 수 있는 스토리지에 저장
  //   // 예: Supabase, Firebase, 자체 서버 등
  //   final audioUrl =
  //       "https://firebasestorage.googleapis.com/v0/b/celping-b4b43.firebasestorage.app/o/%E1%84%80%E1%85%A9%E1%86%BC%E1%84%80%E1%85%A1%E1%86%AB%20%E1%84%83%E1%85%B5%E1%84%8C%E1%85%A1%E1%84%8B%E1%85%B5%E1%84%82%E1%85%A5%20%E1%84%8B%E1%85%B5%E1%86%AF%E1%84%8B%E1%85%B5%20%E1%84%8C%E1%85%A2%E1%84%86%E1%85%B5%E1%86%BB%E1%84%82%E1%85%B3%E1%86%AB%20%E1%84%8B%E1%85%B5%E1%84%8B%E1%85%B2.mp3?alt=media&token=0fe91205-5a49-4a47-9bd1-5c683612c677";
  //   // await uploadAudioToStorage(audioBytes); // 여기를 구현해야 함

  //   // 🔹 2. 업로드된 URL로 다글로에 전송
  //   final res = await http.post(
  //     Uri.parse('https://apis.daglo.ai/stt/v1/async/transcripts'),
  //     headers: {
  //       'Authorization': 'Bearer $dagloApiKey',
  //       'Content-Type': 'application/json',
  //     },
  //     body: jsonEncode({
  //       "audio": {
  //         "source": {
  //           "url": audioUrl,
  //         }
  //       }
  //     }),
  //   );

  //   if (res.statusCode != 200) {
  //     throw "❌ 업로드 실패: ${res.body}";
  //   }

  //   final rid = jsonDecode(res.body)['rid'];

  //   // 🔄 3. Polling으로 결과 받아오기 (최대 1분 대기)
  //   for (int i = 0; i < 12; i++) {
  //     await Future.delayed(const Duration(seconds: 5));
  //     final pollRes = await http.get(
  //       Uri.parse('https://apis.daglo.ai/stt/v1/async/transcripts/$rid'),
  //       headers: {'Authorization': 'Bearer $dagloApiKey'},
  //     );

  //     final json = jsonDecode(pollRes.body);
  //     final status = json['status'];

  //     if (status == 'transcribed') {
  //       return json['sttResults']?[0]?['transcript'] ?? "⚠️ 변환된 텍스트 없음";
  //     } else {
  //       Logger().d("Daglo STT Polling 상태: $status");
  //       // debugPrint("⌛ 변환 대기 중... 상태: $status");
  //     }
  //   }

  //   throw "⏰ 변환 시간 초과 (60초)";
  // }

  Future<String> _callDagloStt(Uint8List audioBytes) async {
    // 1️⃣ 세션 토큰 획득
    final sessionRes = await http.get(
      Uri.parse('https://apis.daglo.ai/stt/v1/stream/sessionTokens'),
      headers: {'Authorization': 'Bearer $dagloApiKey'},
    );

    if (sessionRes.statusCode != 200) {
      throw "❌ Daglo 토큰 오류: ${sessionRes.body}";
    }

    final tokenData = jsonDecode(sessionRes.body);
    final sessionId = tokenData['sessionId'];
    final sessionToken = tokenData['sessionToken'];

    // 2️⃣ 오디오 전송
    final transRes = await http.post(
      Uri.parse('https://apis.daglo.ai/stt/v1/stream/recognize'),
      headers: {
        'Authorization': 'Bearer $sessionToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'sessionId': sessionId,
        'channel': 0,
        'file': base64Encode(audioBytes),
      }),
    );

    if (transRes.statusCode == 200) {
      // Daglo는 실제 STT는 SSE로 받아야 하지만, 여기선 단순화하여 성공 메시지 처리
      return "✅ Daglo 전송 완료 (변환은 SSE 수신 필요)";
    } else {
      throw "❌ Daglo 오류: ${transRes.body}";
    }
  }
}
