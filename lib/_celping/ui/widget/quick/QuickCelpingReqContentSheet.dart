import 'package:flutter/material.dart';

class QuickCelpingReqContentSheet extends StatelessWidget {
  final bool checkService1;
  final bool checkService2;
  final bool checkService3;
  final bool checkService4;
  final bool checkService5;
  final bool checkService6;
  final bool checkService7;
  final bool checkService8;
  final VoidCallback? addReqImgBtnClick;
  final List<Map<String, dynamic>>? albumSelectData;
  final ValueChanged<String>? setReqContent;
  final String? reqContent;
  final bool? reqPostLoading;
  final VoidCallback? registerRequestForm;
  final VoidCallback? closeBottomSheet;
  final VoidCallback? deleteImg;
  final bool Function() onClose;
  final Future<void> Function() onSubmit;

  const QuickCelpingReqContentSheet({
    Key? key,
    this.checkService1 = false,
    this.checkService2 = false,
    this.checkService3 = false,
    this.checkService4 = false,
    this.checkService5 = false,
    this.checkService6 = false,
    this.checkService7 = false,
    this.checkService8 = false,
    this.addReqImgBtnClick,
    this.albumSelectData,
    this.setReqContent,
    this.reqContent,
    this.reqPostLoading,
    this.registerRequestForm,
    this.closeBottomSheet,
    this.deleteImg,
    required this.onClose,
    required this.onSubmit,
  }) : super(key: key);

  String _getServiceTitle() {
    if (checkService1) return '길안내 요청하기';
    if (checkService2) return '키오스크안내 요청하기';
    if (checkService3) return '스마트폰 사용안내 요청하기';
    if (checkService4) return '생활정보 안내 요청하기';
    if (checkService5) return '대중교통 안내 요청하기';
    if (checkService6) return '심리상담 요청하기';
    if (checkService7) return '검색지원 요청하기';
    if (checkService8) return '기타';
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 25),
          const Text(
            '퀵셀핑 요청안내',
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF313131)),
          ),
          const SizedBox(height: 10),
          Text(
            '셀핑주제: ${_getServiceTitle()}',
            style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF313131)),
          ),
          const Text(
            '주변 셀퍼에게 랜덤하게 요청됩니다.',
            style: TextStyle(fontSize: 18, color: Color(0xFF313131)),
          ),
          const Text(
            '연결시 화상통화 모드로 카메라가 켜집니다.',
            style: TextStyle(fontSize: 18, color: Color(0xFF313131)),
          ),
          const SizedBox(height: 25),
          const Text(
            '요청서 상세내용 작성 (선택사항)',
            style: TextStyle(fontSize: 20, color: Color(0xFF313131)),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F9FD),
                    borderRadius: BorderRadius.circular(32),
                    border:
                        Border.all(color: const Color(0xFFC9C6E1), width: 0.5),
                  ),
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '사진/이미지 추가',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: addReqImgBtnClick,
                icon:
                    const Icon(Icons.add_circle, color: Colors.blue, size: 40),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (albumSelectData != null)
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: albumSelectData!.length,
                itemBuilder: (context, index) {
                  final item = albumSelectData![index];
                  return Stack(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // 이미지 상세 보기
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 7),
                          child: Image.network(
                            item['uri'],
                            width: 96,
                            height: 96,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 2,
                        right: 5,
                        child: GestureDetector(
                          onTap: () => deleteImg!(),
                          child: const Icon(Icons.close,
                              color: Colors.red, size: 20),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          const SizedBox(height: 18),
          Container(
            height: 176,
            margin: const EdgeInsets.symmetric(horizontal: 40),
            decoration: BoxDecoration(
              color: const Color(0xFFF9F9FD),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFC9C6E1), width: 0.5),
            ),
            child: TextField(
              onChanged: setReqContent,
              maxLines: null,
              decoration: const InputDecoration(
                hintText: '요청내용 추가',
                hintStyle: TextStyle(color: Color(0xFFC6C9D3)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(16),
              ),
            ),
          ),
          const SizedBox(height: 19),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                reqPostLoading == true
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: registerRequestForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          // primary: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text(
                          '요청하기',
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                      ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: closeBottomSheet,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    // primary: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    '취소하기',
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
