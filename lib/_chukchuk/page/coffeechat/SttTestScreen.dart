import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:lms_app/_chukchuk/page/coffeechat/SttTestService.dart';
import 'package:lms_app/_plugin/easy_audio_trimmer/easy_audio_trimmer.dart';
import 'package:logger/logger.dart';

class SttTestScreen extends StatefulWidget {
  const SttTestScreen({super.key});

  @override
  State<SttTestScreen> createState() => _SttTestScreenState();
}

class _SttTestScreenState extends State<SttTestScreen> {
  PlatformFile? selectedAudioFile;
  String selectedMode = 'google';
  String sttResult = '';
  bool isLoading = false;

  String selectedProcessing = 'raw';
  double _startValue = 0.0;
  double _endValue = 0.0;
  bool _isPlaying = false;
  final Trimmer _trimmer = Trimmer();

  final sttService = SttTestService(
    openaiApiKey:
     "YOUR_OPENAI_API_KEY",
    googleApiKey: "",
    dagloApiKey: "",
  );

  String postProcessMode = 'summary';
  String processedResult = '';
  bool isAudioLoaded = false;

  void _pickAudioFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav', 'm4a'],
      withData: true,
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        selectedAudioFile = result.files.first;
        isAudioLoaded = false; // 초기화
      });

      await _trimmer.loadAudio(audioFile: File(result.files.first.path!));

      // 오디오 로딩 완료 후 상태 업데이트
      if (mounted) {
        setState(() {
          isAudioLoaded = true;
        });
      }
    }
  }

  // void _pickAudioFile() async {
  //   final result = await FilePicker.platform.pickFiles(
  //     type: FileType.custom,
  //     allowedExtensions: ['mp3', 'wav', 'm4a'],
  //     withData: true,
  //   );

  //   if (result != null && result.files.isNotEmpty) {
  //     setState(() => selectedAudioFile = result.files.first);
  //     await _trimmer.loadAudio(audioFile: File(result.files.first.path!));
  //   }
  // }

  Future<String?> saveTrimmedAudioAsFuture({
    required Trimmer trimmer,
    required double start,
    required double end,
  }) {
    final completer = Completer<String?>();

    trimmer.saveTrimmedAudio(
      startValue: start,
      endValue: end,
      audioFileName: DateTime.now().millisecondsSinceEpoch.toString(),
      applyAudioEncoding: true,
      onSave: (path) {
        completer.complete(path);
      },
    );

    return completer.future;
  }

  void _trimAndStartStt() async {
    setState(() => isLoading = true);
    Logger().i('Start Value: $_startValue');
    Logger().i('End Value: $_endValue');

    try {
      // 🔸 1. 트리밍 & 로컬 저장
      final outputPath = await saveTrimmedAudioAsFuture(
        trimmer: _trimmer,
        start: _startValue,
        end: _endValue,
      );

      if (outputPath == null) throw '❌ 트리밍 실패';

      final bytes = await File(outputPath).readAsBytes();
      Logger().i("🔊 Trimmed audio size: ${bytes.length} bytes");

      String rawText = '';

      // 🔸 2. 모드 분기 처리
      if (selectedMode == 'google') {
        // 👉 Google: GCS 업로드 → LongRunningRecognize
        final gcsUri = await sttService.uploadAudioToFirebaseStorage(bytes);
        Logger().i("📤 GCS URI: $gcsUri");

        rawText = await sttService.callGoogleLongStt(gcsUri);
        Logger().i("✅ Google STT 완료");
      } else {
        // 👉 Whisper, Daglo 등 직접 바이트 전달
        rawText = await sttService.request(
          mode: selectedMode,
          audioBytes: bytes,
        );
        Logger().i("✅ $selectedMode STT 완료");
      }

      // 🔸 3. 후처리
      String processed = rawText;
      if (selectedProcessing != 'raw') {
        processed = await sttService.postProcessWhisperText(
          text: rawText,
          mode: selectedProcessing,
        );
      }

      setState(() => sttResult = processed);
    } catch (e) {
      Logger().e('STT 변환 실패: $e');
      setState(() => sttResult = '❌ 변환 실패: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _startStt() async {
    if (selectedAudioFile == null) return;

    setState(() {
      isLoading = true;
      sttResult = '';
    });

    final file = selectedAudioFile!;
    final bytes = file.bytes ?? await File(file.path!).readAsBytes();

    try {
      final resultText = await sttService.request(
        mode: selectedMode,
        audioBytes: bytes,
      );

      setState(() {
        sttResult = resultText;
      });
    } catch (e) {
      setState(() {
        Logger().e('STT 변환 실패: $e');
        sttResult = '❌ 변환 실패: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  String formatDuration(double ms) {
    final seconds = (ms / 1000).floor();
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🎧 STT 테스트 센터')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: _pickAudioFile,
                child: const Text('오디오 파일 업로드'),
              ),
              const SizedBox(height: 12),
              if (selectedAudioFile != null)
                Text('파일 선택됨: ${selectedAudioFile!.name}'),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text("STT 모드 선택: "),
                  const SizedBox(width: 12),
                  DropdownButton<String>(
                    value: selectedMode,
                    items: const [
                      DropdownMenuItem(
                          value: 'google', child: Text("Google STT")),
                      DropdownMenuItem(
                          value: 'whisper', child: Text("Whisper AI")),
                      DropdownMenuItem(value: 'daglo', child: Text("Daglo")),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => selectedMode = value);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: isLoading ? null : _trimAndStartStt,
                // _startStt,
                child: isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text("🎙️ 변환 시작"),
              ),
              const SizedBox(height: 24),
              if (sttResult.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(12),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    sttResult,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text("후처리 선택: "),
                  const SizedBox(width: 12),
                  DropdownButton<String>(
                    value: postProcessMode,
                    items: const [
                      DropdownMenuItem(value: 'summary', child: Text("요약")),
                      DropdownMenuItem(value: 'keyword', child: Text("키워드 추출")),
                      DropdownMenuItem(
                          value: 'transcript', child: Text("회의록 형식")),
                      DropdownMenuItem(value: 'qa', child: Text("질의응답")),
                      DropdownMenuItem(value: 'emotion', child: Text("감정 분석")),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => postProcessMode = value);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: isLoading || sttResult.isEmpty
                    ? null
                    : () async {
                        setState(() => isLoading = true);
                        try {
                          final result =
                              await sttService.postProcessWhisperText(
                            text: sttResult,
                            mode: postProcessMode,
                          );
                          setState(() => processedResult = result);
                        } catch (e) {
                          setState(() => processedResult = "❌ 후처리 실패: $e");
                        } finally {
                          setState(() => isLoading = false);
                        }
                      },
                child: const Text("💡 후처리 실행"),
              ),
              const SizedBox(height: 24),
              if (processedResult.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("🧠 가공된 결과:",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        processedResult,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 24),
              const Divider(),
              ElevatedButton(
                onPressed: isLoading ? null : _trimAndStartStt,
                child: const Text("✂️ 선택 구간만 변환"),
              ),
              if (isAudioLoaded)
                // if (selectedAudioFile != null)
                // if (_trimmer.audioPlayer != null)
                TrimViewer(
                  trimmer: _trimmer,
                  barColor: Colors.red,
                  backgroundColor: Colors.white,
                  //  Colors.white,
                  viewerHeight: 60.0,
                  viewerWidth: MediaQuery.of(context).size.width,
                  allowAudioSelection: true,
                  onChangeStart: (v) {
                    _startValue = v;
                    Logger().i('Start Value: ${formatDuration(_startValue)}');
                    setState(() {});
                  },
                  onChangeEnd: (v) {
                    _endValue = v;
                    Logger().i('End Value: ${formatDuration(_endValue)}');
                    setState(() {});
                  },
                  // => _endValue = v,
                  onChangePlaybackState: (v) => setState(() => _isPlaying = v),
                ),
              Text(
                'Start: ${formatDuration(_startValue)}, End: ${formatDuration(_endValue)}',
                // 'Start: ${_startValue.toStringAsFixed(2)}s, End: ${_endValue.toStringAsFixed(2)}s',
                style: const TextStyle(fontSize: 16),
              ),
              IconButton(
                icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                onPressed: () async {
                  final playing = await _trimmer.audioPlaybackControl(
                    startValue: _startValue,
                    endValue: _endValue,
                  );
                  setState(() => _isPlaying = playing);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
