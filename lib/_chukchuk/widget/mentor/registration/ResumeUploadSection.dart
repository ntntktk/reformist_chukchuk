import 'package:flutter/material.dart';

/// **📂 이력서 업로드 & 채용 사이트 선택**
class ResumeUploadSection extends StatelessWidget {
  final VoidCallback onUploadPDF;
  final Function(String) onSelectRecruitmentSite;

  const ResumeUploadSection({
    super.key,
    required this.onUploadPDF,
    required this.onSelectRecruitmentSite,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 📂 PDF 직접 업로드
        ElevatedButton.icon(
          onPressed: onUploadPDF,
          icon: const Icon(Icons.upload_file),
          label: const Text("PDF 이력서 업로드"),
        ),
        const SizedBox(height: 10),

        /// 🌐 채용 사이트에서 이력서 불러오기
        const Text("또는 채용 사이트에서 이력서를 가져오세요"),
        const SizedBox(height: 10),

        /// 🌟 채용 사이트 선택 버튼
        Wrap(
          spacing: 10,
          children: [
            _RecruitmentSiteButton(
              logo: "assets/saramin_logo.png",
              name: "사람인",
              onPressed: () => onSelectRecruitmentSite("Saramin"),
            ),
            _RecruitmentSiteButton(
              logo: "assets/jobkorea_logo.png",
              name: "잡코리아",
              onPressed: () => onSelectRecruitmentSite("JobKorea"),
            ),
            _RecruitmentSiteButton(
              logo: "assets/wanted_logo.png",
              name: "원티드",
              onPressed: () => onSelectRecruitmentSite("Wanted"),
            ),
            _RecruitmentSiteButton(
              logo: "assets/jumpit_logo.png",
              name: "점핏",
              onPressed: () => onSelectRecruitmentSite("Jumpit"),
            ),
          ],
        ),
      ],
    );
  }
}

/// **🔹 채용 사이트 버튼**
class _RecruitmentSiteButton extends StatelessWidget {
  final String logo;
  final String name;
  final VoidCallback onPressed;

  const _RecruitmentSiteButton({
    super.key,
    required this.logo,
    required this.name,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        side: const BorderSide(color: Colors.grey),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(logo, width: 24, height: 24),
          const SizedBox(width: 8),
          Text(name, style: const TextStyle(color: Colors.black)),
        ],
      ),
    );
  }
}
