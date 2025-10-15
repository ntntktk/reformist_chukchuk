import 'package:flutter/material.dart';

class OptionCard extends StatelessWidget {
  final String method;
  final String title;
  final String imageAsset; // 이미지 경로로 변경
  final String? badge;
  final bool isSelected;
  final VoidCallback onTap;

  const OptionCard({
    super.key,
    required this.method,
    required this.title,
    required this.imageAsset,
    this.badge,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 229,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF1A4BFF) : Colors.grey.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
          color: isSelected ? const Color(0xFFF7F9FF) : Colors.white,
          boxShadow: [
            if (!isSelected)
              BoxShadow(
                color: Colors.grey.shade100,
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 84,
              width: 84,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Image.asset(
                  imageAsset,
                  width: 40,
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (badge != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF1A4BFF)),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF1A4BFF),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class OptionCard extends StatelessWidget {
//   final String method;
//   final String title;
//   final IconData icon;
//   final String? badge;
//   final bool isSelected;
//   final VoidCallback onTap;

//   const OptionCard({
//     super.key,
//     required this.method,
//     required this.title,
//     required this.icon,
//     this.badge,
//     required this.isSelected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 229,
//         // width: double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: isSelected ? const Color(0xFF1A4BFF) : Colors.grey.shade300,
//             width: 2,
//           ),
//           borderRadius: BorderRadius.circular(16),
//           color: isSelected ? const Color(0xFFF7F9FF) : Colors.white,
//         ),
//         child: Column(
//           children: [
//             Icon(icon,
//                 size: 48, color: isSelected ? Color(0xFF1A4BFF) : Colors.grey),
//             const SizedBox(height: 8),
//             if (badge != null)
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: const Color(0xFF1A4BFF)),
//                 ),
//                 child: Text(
//                   badge!,
//                   style:
//                       const TextStyle(fontSize: 12, color: Color(0xFF1A4BFF)),
//                 ),
//               ),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(fontSize: 16),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
