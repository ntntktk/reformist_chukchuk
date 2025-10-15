import 'dart:async';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:lms_app/_chukchuk/supabase/api/coffeechat/audio/stt_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/data/stt/stt_service.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/stt/stt_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:logger/logger.dart';

final coffeeChatAudioControllerProvider =
    StateNotifierProvider<CoffeeChatAudioController, AsyncValue<String?>>(
  (ref) {
    final sttService = ref.watch(sttServiceProvider);
    return CoffeeChatAudioController(sttService);
  },
);

class CoffeeChatAudioController extends StateNotifier<AsyncValue<String?>> {
  final SttService sttService;
  FlutterSoundRecorder? _recorder;
  String? _filePath;
  bool _isRecording = false;

  CoffeeChatAudioController(this.sttService)
      : super(const AsyncValue.loading()) {
    _recorder = FlutterSoundRecorder();
  }

  /// ✅ **녹음 시작**
  Future<void> startRecording() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      _filePath = '${dir.path}/coffeechat_audio.wav';

      await _recorder!.openRecorder();
      await _recorder!.startRecorder(toFile: _filePath, codec: Codec.pcm16WAV);
      _isRecording = true;

      Logger().i("🎤 녹음 시작: $_filePath");
      state = AsyncValue.data(null);
    } catch (e) {
      Logger().e("❌ 녹음 시작 실패: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// ✅ **녹음 중지 및 파일 경로 반환**
  Future<String?> stopRecording() async {
    try {
      await _recorder!.stopRecorder();
      _isRecording = false;

      Logger().i("🛑 녹음 종료: $_filePath");
      return _filePath;
    } catch (e) {
      Logger().e("❌ 녹음 중지 실패: $e");
      return null;
    }
  }

  /// ✅ **녹음된 파일 STT 변환 요청 (Whisper)**
  Future<void> transcribeWithWhisper(String chatSessionId) async {
    if (_filePath == null) return;
    state = const AsyncValue.loading();

    try {
      final transcript =
          await sttService.transcribeWithWhisper(_filePath!, chatSessionId);
      Logger().i("✅ Whisper STT 변환 완료: $transcript");
      state = AsyncValue.data(transcript);
    } catch (e) {
      Logger().e("❌ Whisper STT 오류: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// ✅ **녹음된 파일 STT 변환 요청 (Daglo)**
  Future<void> transcribeWithDaglo(String chatSessionId) async {
    if (_filePath == null) return;
    state = const AsyncValue.loading();

    try {
      final transcript =
          await sttService.transcribeWithDaglo(_filePath!, chatSessionId);
      Logger().i("✅ Daglo STT 변환 완료: $transcript");
      state = AsyncValue.data(transcript);
    } catch (e) {
      Logger().e("❌ Daglo STT 오류: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
