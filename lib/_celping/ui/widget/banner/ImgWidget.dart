import 'dart:async';

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:logger/logger.dart';

class ImgWidget extends StatefulWidget {
  final Map<String, dynamic> bannerComponent;

  const ImgWidget({Key? key, required this.bannerComponent}) : super(key: key);

  @override
  _ImgWidgetState createState() => _ImgWidgetState();
}

class _ImgWidgetState extends State<ImgWidget> {
  double? imageHeight;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadImageHeight();
  }

  Future<void> _loadImageHeight() async {
    try {
      final imageUrl = widget.bannerComponent['imageUrl'];
      if (imageUrl != null && imageUrl.isNotEmpty) {
        // 이미지 크기 가져오기
        final size = await _getImageSize(imageUrl);
        setState(() {
          imageHeight = size['height'];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      Logger().e("Error loading image size: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<Map<String, double>> _getImageSize(String imageUrl) async {
    final completer = Completer<Map<String, double>>();
    final image = Image.network(imageUrl);
    image.image.resolve(const ImageConfiguration()).addListener(
      ImageStreamListener((info, _) {
        completer.complete({
          'width': info.image.width.toDouble(),
          'height': info.image.height.toDouble(),
        });
      }),
    );
    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    final bannerComponent = widget.bannerComponent;

    return Container(
      child: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : bannerComponent['imageUrl'] != null
              ? CachedNetworkImage(
                  imageUrl: bannerComponent['imageUrl'],
                  height: imageHeight,
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                )
              : Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                  child: Text(
                    bannerComponent['title'] ?? '',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: bannerComponent['color'] == 'white'
                          ? Colors.white
                          : const Color(0xFF636363),
                    ),
                  ),
                ),
    );
  }
}
