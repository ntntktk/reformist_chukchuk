import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';

class CelpingDoReview extends StatefulWidget {
  final String to;
  final Function(String, int) btmSheetClose;

  const CelpingDoReview(
      {required this.to,
      required this.btmSheetClose,
      Key? key,
      required Future<void> Function(String reviewMessage, int starValue)
          onSubmit,
      required oppoInfo,
      required void Function() closeSheet})
      : super(key: key);

  @override
  _CelpingDoReviewState createState() => _CelpingDoReviewState();
}

class _CelpingDoReviewState extends State<CelpingDoReview> {
  String reviewMessage = '리뷰메시지 선택';
  List<String> reviewMessageList = [];
  int starValue = 5;
  List<int> starList = [1, 1, 1, 1, 1];

  @override
  void initState() {
    super.initState();

    // 리뷰 메시지 초기화
    initializeReviewMessages();

    // 키보드 리스너 추가
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChannels.textInput.invokeMethod('TextInput.hide');
    });
  }

  void initializeReviewMessages() {
    List<String> field = [];
    if (widget.to == 'UserAdminCallViewNew') {
      // 요청자 리뷰 메시지
      field = [
        "친절한 셀퍼에요",
        "셀핑이 도움이 되었어요",
        "이 분야의 전문가에요",
        "자세한 설명을 해주었어요",
        "다음에도 셀핑받고 싶어요",
        "추천하지 않아요",
        "기타(직접작성)"
      ];
    } else {
      // 셀퍼 리뷰 메시지
      field = [
        "친절한 셀퍼에요",
        "설명을 잘 이해해요",
        "존댓말을 사용해요",
        "다음에도 지원하고 싶어요",
        "추천하지 않아요",
        "기타(직접작성)"
      ];
    }
    setState(() {
      reviewMessageList = field;
    });
  }

  void updateStarList(int index) {
    setState(() {
      starList = List.generate(5, (i) => i <= index ? 1 : 0);
      starValue = index + 1;
    });
  }

  void reviewPost() {
    if (reviewMessage == '리뷰메시지 선택') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('리뷰 메시지를 먼저 작성해주세요')),
      );
      return;
    }

    widget.btmSheetClose(reviewMessage, starValue);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        const Text(
          '리뷰 남기기',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          '즐거운 셀핑 되셨나요? 소중한 리뷰를 남겨주셔서 감사합니다.',
          style: TextStyle(fontSize: 12),
        ),
        const SizedBox(height: 24),

        // 별점 설정
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < starList.length; i++)
              IconButton(
                onPressed: () => updateStarList(i),
                icon: Icon(
                  starList[i] == 1 ? Icons.star : Icons.star_border,
                  size: 32,
                  color: Colors.yellow,
                ),
              ),
            Text(
              '$starValue.0',
              style: const TextStyle(fontSize: 30),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // 드롭다운 메뉴
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            hint: const Text('리뷰 메시지 선택'),
            value: reviewMessage == '리뷰메시지 선택' ? null : reviewMessage,
            onChanged: (value) {
              setState(() {
                reviewMessage = value!;
              });
            },
            items: reviewMessageList
                .map((message) => DropdownMenuItem(
                      value: message,
                      child: Text(message),
                    ))
                .toList(),
          ),
        ),
        const SizedBox(height: 16),

        // 리뷰 작성 입력
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: TextFormField(
            maxLength: 100,
            decoration: InputDecoration(
              hintText: '리뷰를 남겨주세요',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.all(16),
            ),
            onChanged: (value) {
              setState(() {
                reviewMessage = value;
              });
            },
          ),
        ),
        const SizedBox(height: 16),

        // 등록 버튼
        ElevatedButton(
          onPressed: reviewPost,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7380FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
            minimumSize: const Size(295, 46),
          ),
          child: const Text(
            '등록완료',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
