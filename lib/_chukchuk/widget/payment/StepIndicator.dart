import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

class StepIndicator extends ConsumerWidget {
  final int currentStep;
  final List<String> steps;

  const StepIndicator({
    super.key,
    required this.currentStep,
    required this.steps,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    final items = List.generate(steps.length, (index) {
      bool isActive = index == currentStep;
      bool isCompleted = index < currentStep;

      return Expanded(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// **🔵 스텝 원형 표시**
            CircleAvatar(
              radius: 12,
              backgroundColor: isActive
                  ? themeRef.primaryColor
                  //  Colors.blue
                  : (isCompleted ? Colors.grey[400] : Colors.grey[300]),
              child: Text(
                "${index + 1}",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isActive ? Colors.white : Colors.black,
                ),
              ),
            ),

            /// **📌 스텝 텍스트**
            const SizedBox(width: 8),
            Text(
              steps[index],
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isActive ? Colors.black : Colors.grey,
              ),
            ),

            /// **➡️ 스텝 간 구분선**
            // if (index != steps.length - 1)
            //   const Padding(
            //     padding: EdgeInsets.symmetric(horizontal: 8),
            //     child: Icon(Icons.arrow_forward_ios_rounded,
            //         size: 12, color: Colors.grey),
            //   ),
          ],
        ),
      );
    });
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          items[0],
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Icon(Icons.arrow_forward_ios_rounded,
                size: 12, color: Colors.grey),
          ),
          items[1],
        ],
      ),
    );
  }
}
