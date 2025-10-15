import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter/material.dart';

class TimerCard extends ConsumerStatefulWidget {
  final Duration elapsed;
  final bool isSummarizing; // ✅ 요약 활성화 여부

  const TimerCard({
    super.key,
    required this.elapsed,
    this.isSummarizing = false,
  });

  @override
  ConsumerState<TimerCard> createState() => _TimerCardState();
}

class _TimerCardState extends ConsumerState<TimerCard> {
  bool _showText = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // 30초 후 텍스트 숨기기
    _timer = Timer(const Duration(seconds: 30), () {
      if (mounted) {
        setState(() => _showText = false);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor =
        widget.isSummarizing ? Colors.black87 : const Color(0xffD1D3D8);

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32),
          margin: const EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              _formatDuration(widget.elapsed),
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.graphic_eq, size: 16, color: Colors.white),
                if (_showText) ...[
                  const SizedBox(width: 4),
                  const Text(
                    'AI 요약',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
