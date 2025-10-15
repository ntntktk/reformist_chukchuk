import 'dart:async';
import 'dart:typed_data';
import 'package:lms_app/_chukchuk/util/constant.dart';
import 'package:lms_app/_legacy/_ideation/ui/data/agora/agora_service.dart';
import 'package:logger/logger.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

const String dagloApiToken = Constants.dagloApiToken;
const String dagloApiHost = 'https://apis.daglo.ai';

class SttService {
  final AgoraService _agoraService; // ✅ AgoraService 의존성 주입
  String? sessionId;
  String? sessionToken;

  /// **🔹 STT 텍스트 스트림 컨트롤러**
  final StreamController<String> _sttStreamController =
      StreamController.broadcast();

  /// **🔹 STT 데이터 스트림**
  Stream<String> get sttStream => _sttStreamController.stream;

  SttService(this._agoraService);
  void dispose() {
    _sttStreamController.close();
  }

  /// **🔹 STT 서비스 초기화**
  Future<void> initialize() async {
    // await _agoraService.initialize(); // ✅ Agora 초기화
    await _getDagloSessionToken(); // ✅ Daglo 세션 토큰 발급
    await _agoraService
        .registerAudioFrameObserver(sendAudioStream); // ✅ 오디오 데이터 캡처 & 전송
  }

  /// **🔹 Daglo STT 세션 토큰 발급**
  Future<void> _getDagloSessionToken() async {
    final response = await http.get(
      Uri.parse('$dagloApiHost/stt/v1/stream/sessionTokens'),
      headers: {'Authorization': 'Bearer $dagloApiToken'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      sessionId = data['sessionId'];
      sessionToken = data['sessionToken'];
      Logger().i("🔹 Daglo STT 세션 생성 완료: $sessionId $sessionToken");

      _listenToDagloStream();
    } else {
      Logger().e("❌ Daglo STT 세션 생성 실패");
    }
  }

  /// **🔹 실시간 STT 데이터 수신**
  void _listenToDagloStream() async {
    if (sessionId == null || sessionToken == null) return;

    final response = await http.get(
      Uri.parse('$dagloApiHost/stt/v1/stream/sse/$sessionId'),
      headers: {'Authorization': 'Bearer $sessionToken'},
    );

    Logger().i('🔹 Daglo STT 스트림 연결 시도 $sessionId');

    if (response.statusCode == 200) {
      final lines = response.body.split('\n');
      for (var line in lines) {
        if (line.isNotEmpty) {
          final data = jsonDecode(line);
          String transcript = data['sttResult']['transcript'];

          Logger().i('🔹 Daglo 변환 텍스트: $transcript');

          _sttStreamController.add(transcript);
        }
      }
    } else {
      Logger().e("❌ Daglo STT 스트림 오류");
    }
  }

  /// **🔹 Agora 오디오 프레임 전송 -> Daglo STT**
  Future<void> sendAudioStream(Uint8List audioData) async {
    if (sessionId == null || sessionToken == null) {
      Logger().w("⚠️ Daglo 세션이 설정되지 않음");
      return;
    }

    try {
      String base64Audio = base64Encode(audioData);
      Logger().i("🎤 오디오 데이터 Base64 인코딩 완료 (길이: ${base64Audio.length} bytes)");

      final response = await http.post(
        Uri.parse('$dagloApiHost/stt/v1/stream/recognize'),
        headers: {
          'Authorization': 'Bearer $sessionToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'sessionId': sessionId,
          'channel': 0,
          'file': base64Audio,
        }),
      );

      if (response.statusCode == 200) {
        Logger().i("✅ Daglo API 오디오 전송 성공");
      } else {
        Logger().e("❌ Daglo API 오디오 전송 실패: ${response.body}");
      }
    } catch (e) {
      Logger().e("❌ Daglo STT 요청 중 오류 발생: $e");
    }
  }

  /// **🔹 Agora 채널 입장**
  Future<void> joinAgoraChannel(
      {required String channelId, required String uid}) async {
    await _agoraService.joinChannel(channelId, uid);
  }

  /// **🔹 Agora 채널 퇴장**
  Future<void> leaveAgoraChannel() async {
    await _agoraService.leaveChannel();
  }
}
