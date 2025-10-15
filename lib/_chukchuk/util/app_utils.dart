// lib/common/utils/app_utils.dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import 'package:path/path.dart' as p;

import 'package:flutter/material.dart';

class AppUtils {
  /// 오디오 파일을 N초 단위로 자르는 함수

  static Future<List<File>> splitAudioFile({
    required File audioFile,
    required int chunkDurationSeconds,
  }) async {
    final outputDir = await getTemporaryDirectory();
    final outputPathBase = p.join(outputDir.path, 'split_audio');
    await Directory(outputPathBase).create(recursive: true);

    // 1️⃣ 전체 길이 측정 (ffprobe 활용)
    final durationCommand = "-i ${audioFile.path} -f null -"; // ffprobe 대체 커맨드
    int totalDuration = 0;

    await FFmpegKit.execute(durationCommand).then((session) async {
      final logs = await session.getAllLogs();
      for (final log in logs) {
        final match = RegExp(r"Duration: (\d+):(\d+):(\d+.\d+)")
            .firstMatch(log.getMessage());
        if (match != null) {
          final hours = int.parse(match.group(1)!);
          final minutes = int.parse(match.group(2)!);
          final seconds = double.parse(match.group(3)!);
          totalDuration = (hours * 3600 + minutes * 60 + seconds).floor();
          break;
        }
      }
    });

    // 2️⃣ 자르기 실행
    final List<File> chunks = [];

    for (int start = 0; start < totalDuration; start += chunkDurationSeconds) {
      final outputPath = p.join(outputPathBase,
          'chunk_${start}_to_${start + chunkDurationSeconds}.mp3');

      final command = '-i ${audioFile.path} '
          '-ss $start -t $chunkDurationSeconds -acodec copy $outputPath';

      await FFmpegKit.execute(command);
      chunks.add(File(outputPath));
    }

    return chunks;
  }

  static InputDecoration inputDecoration({
    required String hintText,
    bool hasValue = false, // ✅ 입력 여부에 따라 배경색 변경
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 14,
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      filled: true,
      fillColor: hasValue ? const Color(0xFFF1F3F5) : Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      suffixIcon: suffixIcon,
    );
  }

  // static InputDecoration inputDecoration({
  //   required String hintText,
  //   Widget? suffixIcon,
  // }) {
  //   return InputDecoration(
  //     hintText: hintText,
  //     hintStyle: const TextStyle(
  //       color: Colors.grey,
  //       fontSize: 14,
  //     ),
  //     contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
  //     filled: true,
  //     fillColor: const Color(0xFFF5F6F7), // 연한 회색 배경
  //     border: OutlineInputBorder(
  //       borderRadius: BorderRadius.circular(12),
  //       borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
  //     ),
  //     enabledBorder: OutlineInputBorder(
  //       borderRadius: BorderRadius.circular(12),
  //       borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
  //     ),
  //     suffixIcon: suffixIcon,
  //   );
  // }
}
