import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ChatImgDetail extends StatefulWidget {
  final String url;

  const ChatImgDetail({Key? key, required this.url}) : super(key: key);

  @override
  _ChatImgDetailState createState() => _ChatImgDetailState();
}

class _ChatImgDetailState extends State<ChatImgDetail> {
  bool loading = true; // 로딩 상태
  double? imgHeight; // 이미지 높이
  double? imgWidth; // 이미지 너비
  double scale = 1.0; // 이미지 확대 비율
  double? originWidth; // 원본 너비
  double? originHeight; // 원본 높이
  late ScrollController scrollController; // 스크롤 컨트롤러

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    _fetchImageSize();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  // 이미지 크기 가져오기
  Future<void> _fetchImageSize() async {
    try {
      // 네트워크로부터 이미지 크기 가져오기 (더미 없이 실제 데이터 사용)
      final image =
          await NetworkAssetBundle(Uri.parse(widget.url)).load(widget.url);
      final decodedImage =
          await decodeImageFromList(image.buffer.asUint8List());

      setState(() {
        originWidth = decodedImage.width.toDouble();
        originHeight = decodedImage.height.toDouble();
        imgHeight = (MediaQuery.of(context).size.width * decodedImage.height) /
            decodedImage.width;
        imgWidth = MediaQuery.of(context).size.width;
        loading = false;
      });
    } catch (e) {
      print("이미지 크기 로드 중 오류 발생: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final windowHeight = MediaQuery.of(context).size.height;
    final windowWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // 로딩 화면
            if (loading)
              Center(
                child: CircularProgressIndicator(),
              )
            else
              // 이미지 확대 및 스크롤 가능 영역
              InteractiveViewer(
                minScale: 1.0,
                maxScale: 3.0,
                onInteractionStart: (details) {
                  setState(() {
                    scale = 1.0;
                  });
                },
                onInteractionUpdate: (details) {
                  setState(() {
                    scale = details.scale;
                  });
                },
                child: Container(
                  alignment: Alignment.center,
                  child:
                      (windowWidth * (originHeight ?? 1)) / (originWidth ?? 1) <
                              windowHeight
                          ? Image.network(
                              widget.url,
                              width: windowWidth,
                              height: windowHeight,
                              fit: BoxFit.contain,
                            )
                          : ListView(
                              controller: scrollController,
                              children: [
                                SizedBox(
                                  height: imgHeight,
                                  width: imgWidth,
                                  child: WebViewWidget(
                                    controller: WebViewController()
                                      ..setJavaScriptMode(
                                        JavaScriptMode.unrestricted,
                                      )
                                      ..loadRequest(Uri.parse(widget.url)),
                                    // initialUrl: widget.url,
                                    // javascriptMode: JavascriptMode.unrestricted,
                                  ),
                                ),
                              ],
                            ),
                ),
              ),
            // 뒤로 가기 버튼
            Positioned(
              top: 16,
              left: 16,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
