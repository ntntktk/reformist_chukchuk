import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CompanyInfo extends StatelessWidget {
  const CompanyInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('사업자 정보확인', style: TextStyle(fontSize: 16)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SafeArea(
        child: buildBody(),
      ),
    );
  }

  Widget buildBody() {
    const double paddingHorizontal = 16.0;
    const double verticalSpacing = 14.0;
    const Divider divider = Divider(color: Color(0xFFF5F5F5), thickness: 1);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: paddingHorizontal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: verticalSpacing),
          buildInfoRow('상호', '(주)리포미스트'),
          divider,
          const SizedBox(height: verticalSpacing),
          buildInfoRow('대표자명', '주일형'),
          divider,
          const SizedBox(height: verticalSpacing),
          buildInfoRow('대표 전화번호', '02-897-0230'),
          divider,
          const SizedBox(height: verticalSpacing),
          buildInfoRow('통신판매번호', '2022-경기광명-1049'),
          divider,
          const SizedBox(height: verticalSpacing),
          buildInfoRow('사업자등록번호', '828-87-02479'),
          divider,
          const SizedBox(height: verticalSpacing),
          buildInfoRow('전자우편(E-mail)', 'contact@celping.com'),
          divider,
          const SizedBox(height: verticalSpacing),
          buildInfoRow('사업장소재지', '경기도 광명시 일직로 72, C-1306'),
          divider,
          const SizedBox(height: verticalSpacing),
          buildInfoRow('통신판매업 신고기관명', '경기도 광명시청(02-2680-6226)'),
          divider,
        ],
      ),
    );
  }

  Widget buildInfoRow(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
