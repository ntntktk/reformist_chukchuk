import 'package:flutter/material.dart';
import 'dart:io';

class BusinessCardUploadSection extends StatelessWidget {
  final List<File> uploadedImages;
  final VoidCallback onUploadTap;
  final VoidCallback onClear;

  const BusinessCardUploadSection({
    super.key,
    required this.uploadedImages,
    required this.onUploadTap,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final hasUploaded = uploadedImages.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "명함을 업로드 해주세요",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            "실명과 연락처(휴대전화 번호, 이메일 등)이 보이게\n명함 3장을 함께 촬영한 사진을 업로드 해주세요",
            style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              1,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Image.asset(
                  'assets/images/card_sample.png',
                  height: 50,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            "현재 재직중인 회사의 명함을 업로드 해주세요\n개인사업자, 프리랜서 명함도 가능합니다.",
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 16),

          // 👇 업로드 상태에 따른 분기
          hasUploaded
              ? Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 12, right: 12),
                      width: double.infinity,
                      height: 160,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD0B1A1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: uploadedImages.map((file) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  file,
                                  height: 100,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    // ❌ 삭제 버튼
                    Positioned(
                      top: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: onClear,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              4,
                            ),
                            color: Color(0xFF696CFF),
                          ),
                          padding: const EdgeInsets.all(4),
                          child: const Icon(
                            Icons.close,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : GestureDetector(
                  onTap: onUploadTap,
                  child: Container(
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F6F8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child:
                          Icon(Icons.upload, size: 32, color: Colors.black54),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

// class BusinessCardUploadSection extends StatelessWidget {
//   final VoidCallback onUploadTap;

//   const BusinessCardUploadSection({
//     super.key,
//     required this.onUploadTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "명함을 업로드 해주세요",
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 12),
//           const Text(
//             "실명과 연락처(휴대전화 번호, 이메일 등)이 보이게\n명함 3장을 함께 촬영한 사진을 업로드 해주세요",
//             style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
//           ),
//           const SizedBox(height: 24),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(
//               1,
//               (index) => Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                 child: Image.asset(
//                   'assets/images/card_sample.png',
//                   // width: 60,
//                   height: 50,
//                   // 38,
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 32),
//           const Text(
//             "현재 재직중인 회사의 명함을 업로드 해주세요\n개인사업자, 프리랜서 명함도 가능합니다.",
//             style: TextStyle(fontSize: 13, color: Colors.black54),
//           ),
//           const SizedBox(height: 16),
//           GestureDetector(
//             onTap: onUploadTap,
//             child: Container(
//               height: 160,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: const Color(0xFFF5F6F8),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: const Center(
//                 child: Icon(Icons.upload, size: 32, color: Colors.black54),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
