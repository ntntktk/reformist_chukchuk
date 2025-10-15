import 'package:flutter/material.dart';

class TemplateDetailView extends StatefulWidget {
  final dynamic template;

  const TemplateDetailView({Key? key, required this.template})
      : super(key: key);

  @override
  _TemplateDetailViewState createState() => _TemplateDetailViewState();
}

class _TemplateDetailViewState extends State<TemplateDetailView> {
  late Map<String, dynamic> template;

  @override
  void initState() {
    super.initState();
    template = widget.template;
  }

  Widget buildBody() {
    return Column(
      children: [
        // Template Title and Last Modified Date
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 22, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                template['title'] ?? '',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '최종 수정일 ${template['modifyDate'] ?? ''}',
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),

        // Divider
        const Divider(thickness: 1, color: Color(0xFFF5F5F5), height: 24),

        // Template Details
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Column(
            children: [
              // Category
              buildDetailRow(
                iconPath: 'assets/template/category.png',
                label: '카테고리 지정',
                value: template['activityField']?['content'] ?? '',
              ),

              // Celping Method
              buildDetailRow(
                iconPath: 'assets/template/hand-puple.png',
                label: '셀핑방법',
                value: template['templateType'] == 'VIDEO'
                    ? '비디오'
                    : template['templateType'] == 'VOICE'
                        ? '음성'
                        : '채팅',
              ),

              // Location
              buildDetailRow(
                iconPath: 'assets/template/location.png',
                label: '지역선택',
                value:
                    '${template['locationSi'] ?? ''} ${template['locationDong'] ?? ''}',
              ),

              // Estimated Time
              buildDetailRow(
                iconPath: 'assets/template/alarm.png',
                label: '예상셀핑시간',
                value: template['estimatedTime'] ?? '',
              ),
            ],
          ),
        ),

        // Divider
        const Divider(thickness: 1, color: Color(0xFFF5F5F5), height: 24),

        // Template Content
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 23, 16, 0),
          child: Text(
            template['content'] ?? '',
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget buildDetailRow({
    required String iconPath,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          Row(
            children: [
              Image.asset(iconPath, width: 16, height: 16),
              const SizedBox(width: 4),
              Text(label,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('요청서 템플릿 관리'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/modifyTemplate',
                arguments: {'template': template},
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: buildBody(),
        ),
      ),
    );
  }
}
