import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/template/template.dart';
// import 'package:your_app/services/template_service.dart';

class TemplateScreen extends StatefulWidget {
  const TemplateScreen({Key? key}) : super(key: key);

  @override
  _TemplateScreenState createState() => _TemplateScreenState();
}

class _TemplateScreenState extends State<TemplateScreen> {
  // final TemplateService templateService = TemplateService();

  List<dynamic> templateList = [];
  bool templateListLast = false;
  int templateListPage = 0;

  @override
  void initState() {
    super.initState();
    getTemplateList();
  }

  // 템플릿 목록 가져오기
  Future<void> getTemplateList() async {
    try {
      final response = await TemplateService(apiClient: apiClient)
          .getTemplateByCelperIdx(0, celperIdx: 1);
      setState(() {
        templateList = response?.data['content'];
        templateListLast = response?.data['last'];
        templateListPage = 1;
      });
    } catch (e) {
      print("Error fetching templates: $e");
    }
  }

  // 추가 템플릿 목록 가져오기
  Future<void> getMoreTemplateList() async {
    if (templateListLast) return;
    try {
      final response = await TemplateService(apiClient: apiClient)
          .getTemplateByCelperIdx(templateListPage, celperIdx: 1);
      setState(() {
        templateList.addAll(response?.data['content']);
        templateListLast = response?.data['last'];
        templateListPage++;
      });
    } catch (e) {
      print("Error fetching more templates: $e");
    }
  }

  // 템플릿 삭제
  Future<void> deleteTemplate(int idx) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('템플릿 삭제'),
        content: const Text('템플릿을 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () async {
              try {
                await TemplateService(apiClient: apiClient)
                    .deleteTemplateByTemplateIdx(idx);
                await getTemplateList();
                Navigator.pop(context);
              } catch (e) {
                print("Error deleting template: $e");
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("삭제 실패")),
                );
              }
            },
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  Widget buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: templateList.isNotEmpty
          ? ListView.builder(
              itemCount: templateList.length + (templateListLast ? 0 : 1),
              itemBuilder: (context, index) {
                if (index < templateList.length) {
                  final item = templateList[index];
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/templateDetail',
                          arguments: item,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['title'] ?? '',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item['content'] ?? '',
                                    style: const TextStyle(color: Colors.grey),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteTemplate(item['idx']),
                            ),
                          ],
                        ),
                      ),
                      const Divider(color: Colors.grey),
                    ],
                  );
                } else {
                  // Loading more templates
                  getMoreTemplateList();
                  return const Center(child: CircularProgressIndicator());
                }
              },
            )
          : buildEmptyState(),
    );
  }

  Widget buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.insert_drive_file_outlined,
              size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            "저장된 요청서가 없습니다.",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "요청서를 미리 저장해 두시면, 셀핑 요청 시\n빠르게 요청서를 작성하실 수 있습니다.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/modifyTemplate',
                arguments: {'type': 'INSERT'}),
            icon: const Icon(Icons.add),
            label: const Text("신규 요청서 템플릿 만들기"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("요청서 템플릿 관리")),
      body: buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/modifyTemplate',
            arguments: {'type': 'INSERT'}),
        child: const Icon(Icons.add),
      ),
    );
  }
}
