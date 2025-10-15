import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

Future<Map<String, double>> getImageSize(String uri) async {
  try {
    // 네트워크 이미지를 로드하고 크기 정보를 가져옴
    final Image image = Image.network(uri);
    final Completer<ui.Image> completer = Completer<ui.Image>();

    image.image.resolve(const ImageConfiguration()).addListener(
      ImageStreamListener((ImageInfo info, bool _) {
        completer.complete(info.image);
      }),
    );

    final ui.Image resolvedImage = await completer.future;

    return {
      'width': resolvedImage.width.toDouble(),
      'height': resolvedImage.height.toDouble(),
    };
  } catch (e) {
    throw Exception("이미지 크기를 가져오는 중 오류 발생: $e");
  }
}
