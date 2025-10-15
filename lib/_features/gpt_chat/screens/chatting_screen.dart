import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/_features/gpt_chat/models/question_answer_model.dart';
// import 'package:lms_app/_legacy/_ideation/social_media/app/configs/colors.dart';
import 'package:lms_app/constants/app_constants.dart';
import 'package:logger/logger.dart';
import 'package:nb_utils/nb_utils.dart';

import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';

class ChattingScreen extends StatefulWidget {
  static String tag = '/chatgpt';

  const ChattingScreen({super.key});

  @override
  _ChattingScreenState createState() => _ChattingScreenState();
}

class _ChattingScreenState extends State<ChattingScreen> {
  late OpenAI openAI;
  TextEditingController msgController = TextEditingController();
  final List<QuestionAnswerModel> questionAnswers = [];
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _initializeOpenAI();
  }

  void _initializeOpenAI() {
    openAI = OpenAI.instance.build(
      token: kToken, // OpenAI API 키
      baseOption: HttpSetup(receiveTimeout: const Duration(seconds: 15)),
      enableLog: true,
    );
  }

  void sendMessage() async {
    if (msgController.text.trim().isEmpty) return;

    final question = msgController.text.trim();
    msgController.clear();

    setState(() {
      questionAnswers.insert(
        0,
        QuestionAnswerModel(
          question: question,
          answer: StringBuffer(),
          isLoading: true,
        ),
      );
    });

    List<Map<String, String>> messages = [];
    for (var qa in questionAnswers.reversed) {
      if (qa.answer != null && qa.answer.toString().isNotEmpty) {
        messages.add({"role": "assistant", "content": qa.answer.toString()});
      }
      messages.add({"role": "user", "content": qa.question ?? ""});
    }

    final request = ChatCompleteText(
      messages: messages,
      maxToken: 2000,
      model: Gpt4oMiniChatModel(),
    );

    try {
      final response = await openAI.onChatCompletion(request: request);
      Logger().i('Response: ${response?.choices.first.message?.content}');
      setState(() {
        questionAnswers[0]
            .answer!
            .write(response?.choices.first.message?.content ?? "No response");
        questionAnswers[0].isLoading = false;
      });
    } catch (error) {
      setState(() {
        questionAnswers[0].answer!.write("Error occurred: $error");
        questionAnswers[0].isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    msgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '척척 멘토님 커피챗봇',
          style: GoogleFonts.nanumGothic(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          // 'ChatGPT',
        ),
        actions: [
          GradientAvatar(
              imageUrl:
                  'https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D'),
          // CircleAvatar(
          //   backgroundImage: const NetworkImage(
          //       'https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D'),
          //   radius: 16,
          // ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // setState(() {
              //   questionAnswers.clear();
              // });
            },
          ),

          // IconButton(
          //   icon: const Icon(Icons.delete),
          //   onPressed: () {
          //     setState(() {
          //       questionAnswers.clear();
          //     });
          //   },
          // ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
              child: Image.network(
            'https://wallpapercave.com/wp/wp8872209.jpg',
            fit: BoxFit.cover,
          )),
          Column(
            children: [
              _buildInfoBox(),
              Expanded(
                child: ListView.builder(
                  reverse: true,
                  controller: scrollController,
                  itemCount: questionAnswers.length,
                  itemBuilder: (context, index) {
                    return ChatBubbleWidget(
                      data: questionAnswers[index],
                      isLoading: questionAnswers[index].isLoading == true,
                    );
                  },
                ),
              ),
              _buildMessageInput(),
            ],
          )
        ],
      ),
    );
  }

  /// **🔹 레딧 스타일의 안내 박스**
  Widget _buildInfoBox() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.grey[100], // 🔹 배경색 (연한 회색)
          border: Border.all(color: Colors.grey[400]!, width: 1.5), // 🔹 테두리
          borderRadius: BorderRadius.circular(10), // 🔹 모서리 둥글게
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info, color: Colors.orange, size: 24), // 🔹 아이콘 추가
            const SizedBox(width: 10), // 간격 추가
            Expanded(
              child: Text(
                "💡 척척 멘토님의 커피챗봇과 대화를 나누세요! 더 디테일한 답을 원하시면 직접 커피챗을 신청할 수 있어요.",
                style: GoogleFonts.nanumGothic(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100], // 🔹 배경색 (레딧 스타일)
        border: Border.all(color: Colors.grey[300]!, width: 1.5), // 🔹 테두리 추가
        borderRadius: BorderRadius.circular(12), // 🔹 둥근 모서리
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), // 🔹 부드러운 그림자
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: msgController,
              decoration: InputDecoration(
                hintText: "💬 Ask ChukChukGPT...",
                hintStyle: TextStyle(
                  color: Colors.grey[600], // 🔹 힌트 텍스트 색상
                  fontWeight: FontWeight.w500,
                ),
                filled: true,
                fillColor: Colors.white, // 🔹 입력창 배경색
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 14, horizontal: 16), // 🔹 안쪽 여백
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), // 🔹 둥근 입력 필드
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.blue, width: 1.5),
                ),
              ),
              onSubmitted: (_) => sendMessage(),
            ),
          ),
          const SizedBox(width: 8), // 🔹 간격 추가
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  //  AppColors.primaryColor,
                  Colors.blue, // 🔹 버튼 색상
            ),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white), // 🔹 화이트 아이콘
              onPressed: sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildMessageInput() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.1),
  //           blurRadius: 10,
  //           spreadRadius: 2,
  //         ),
  //       ],
  //     ),
  //     child: Padding(
  //       padding: const EdgeInsets.all(16),
  //       child: Row(
  //         children: [
  //           Expanded(
  //             child: TextField(
  //               controller: msgController,
  //               decoration: const InputDecoration(
  //                 hintText: "Ask ChukChukGPT...",
  //                 border: OutlineInputBorder(),
  //               ),
  //               onSubmitted: (_) => sendMessage(),
  //             ),
  //           ),
  //           const SizedBox(width: 8),
  //           IconButton(
  //             icon: const Icon(Icons.send),
  //             onPressed: sendMessage,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}

class ChatBubbleWidget extends StatelessWidget {
  final QuestionAnswerModel data;
  final bool isLoading;

  const ChatBubbleWidget(
      {super.key, required this.data, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // 왼쪽 정렬 (기본값)
      children: [
        // ✅ 유저의 질문 (오른쪽 정렬)
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              color:
                  // AppColors.secondaryColor,
                  Colors.blue,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
            child: Text(
              data.question ?? "", // ✅ 질문 출력
              style: const TextStyle(color: Colors.black, fontSize: 16),
            ),
          ),
        ),

        const SizedBox(height: 4), // 간격 추가

        // ✅ GPT의 답변 (왼쪽 정렬 + 로고 추가)
        Align(
          alignment: Alignment.centerLeft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 GPT 프로필 이미지 (로고)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CircleAvatar(
                  backgroundImage: const AssetImage('assets/images/logo.png'),
                  radius: 20,
                ),
              ),
              Flexible(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black,
                          ),
                        )
                      : Text(
                          data.answer?.toString() ?? "No response",
                          style: const TextStyle(
                              color: Colors.black87, fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class GradientAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;

  const GradientAvatar({
    super.key,
    required this.imageUrl,
    this.radius = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2 + 6, // 🔹 테두리 두께 반영
      height: radius * 2 + 6,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFD700), // 금색
            Color(0xFFFF8C00), // 오렌지
            Color(0xFFFF1493), // 핑크
            Color(0xFF8A2BE2), // 보라
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(3), // 🔹 테두리 두께 조절
        child: CircleAvatar(
          radius: radius,
          backgroundImage: NetworkImage(imageUrl),
          backgroundColor: Colors.white, // 🔹 테두리와 구분을 위한 배경색
        ),
      ),
    );
  }
}

// class ChatBubbleWidget extends StatelessWidget {
//   final QuestionAnswerModel data;
//   final bool isLoading;

//   const ChatBubbleWidget(
//       {super.key, required this.data, required this.isLoading});

//   @override
//   Widget build(BuildContext context) {
//     Logger().i('Conversation:${data.question} ${data.answer}');
//     bool isUser = data.question != null; // 사용자의 메시지인지 확인
//     // if (!isUser) {
//     //   Logger().i('!User: ${data.answer}');
//     // }
//     return Align(
//       alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
//       child: Row(
//         mainAxisAlignment:
//             isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
//         children: [
//           if (!isUser) ...[
//             // 🔹 GPT 메시지라면 왼쪽에 아바타 추가
//             Padding(
//               padding: const EdgeInsets.only(right: 8),
//               child: CircleAvatar(
//                 backgroundImage: const AssetImage('assets/images/logo.png'),
//                 radius: 20,
//               ),
//             ),
//           ],
//           Flexible(
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//               decoration: BoxDecoration(
//                 color: isUser ? Colors.blue : Colors.grey[300],
//                 borderRadius: BorderRadius.only(
//                   topLeft: const Radius.circular(16),
//                   topRight: const Radius.circular(16),
//                   bottomLeft: isUser ? const Radius.circular(16) : Radius.zero,
//                   bottomRight: isUser ? Radius.zero : const Radius.circular(16),
//                 ),
//               ),
//               child: isLoading
//                   ? const SizedBox(
//                       height: 20,
//                       width: 20,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         color: Colors.white,
//                       ),
//                     )
//                   : Text(
//                       isUser
//                           ? data.question ?? ""
//                           : data.answer!.toString(), // ✅ 수정
//                       style: TextStyle(
//                         color: isUser ? Colors.white : Colors.black87,
//                         fontSize: 16,
//                       ),
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

/// **🔹 채팅 버블 위젯**
// class ChatBubbleWidget extends StatelessWidget {
//   final QuestionAnswerModel data;
//   final bool isLoading;

//   const ChatBubbleWidget(
//       {super.key, required this.data, required this.isLoading});

//   @override
//   Widget build(BuildContext context) {
//     bool isUser = data.question != null; // 사용자의 메시지인지 확인
//     if (!isUser) {
//       Logger().i('!User: ${data.question}');
//     }
//     return Align(
//       alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
//       child: Row(
//         mainAxisAlignment:
//             isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
//         children: [
//           if (!isUser) ...[
//             // 🔹 GPT 메시지라면 왼쪽에 아바타 추가
//             Padding(
//               padding: const EdgeInsets.only(right: 8),
//               child: CircleAvatar(
//                 backgroundImage: const AssetImage(
//                   'assets/images/logo.png',
//                 ),
//                 radius: 20,
//               ),
//             ),
//           ],
//           Flexible(
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//               decoration: BoxDecoration(
//                 color: isUser ? Colors.blue : Colors.grey[300],
//                 borderRadius: BorderRadius.only(
//                   topLeft: const Radius.circular(16),
//                   topRight: const Radius.circular(16),
//                   bottomLeft: isUser ? const Radius.circular(16) : Radius.zero,
//                   bottomRight: isUser ? Radius.zero : const Radius.circular(16),
//                 ),
//               ),
//               child: isLoading
//                   ? const SizedBox(
//                       height: 20,
//                       width: 20,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         color: Colors.white,
//                       ),
//                     )
//                   : Text(
//                       isUser ? data.question ?? "" : data.answer.toString(),
//                       style: TextStyle(
//                         color: isUser ? Colors.white : Colors.black87,
//                         fontSize: 16,
//                       ),
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ChattingScreen extends StatefulWidget {
//   static String tag = '/chatgpt';

//   const ChattingScreen({super.key});

//   @override
//   _ChattingScreenState createState() => _ChattingScreenState();
// }

// class _ChattingScreenState extends State<ChattingScreen> {
//   // ChatGPT SDK 초기화
//   late OpenAI openAI;

//   // 컨트롤러 및 상태 변수
//   TextEditingController msgController = TextEditingController();
//   final List<QuestionAnswerModel> questionAnswers = [];
//   ScrollController scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _initializeOpenAI();
//   }

//   // OpenAI 초기화
//   void _initializeOpenAI() {
//     openAI = OpenAI.instance.build(
//       token: kToken,
//       // "your-api-key", // 여기에 OpenAI API 키를 입력하세요
//       baseOption: HttpSetup(receiveTimeout: const Duration(seconds: 15)),
//       enableLog: true,
//     );
//   }

//   void sendMessage() async {
//     if (msgController.text.trim().isEmpty) return;

//     final question = msgController.text.trim();
//     msgController.clear();

//     // 새로운 질문 추가
//     setState(() {
//       questionAnswers.insert(
//         0,
//         QuestionAnswerModel(
//           question: question,
//           answer: StringBuffer(),
//           isLoading: true,
//         ),
//       );
//     });

//     // 이전 대화 포함
//     List<Map<String, String>> messages = [];
//     for (var qa in questionAnswers.reversed) {
//       if (qa.answer != null && qa.answer.toString().isNotEmpty) {
//         messages.add({"role": "assistant", "content": qa.answer.toString()});
//       }
//       messages.add({"role": "user", "content": qa.question ?? ""});
//     }

//     final request = ChatCompleteText(
//       messages: messages, // 전체 대화 내역 포함
//       maxToken: 2000,
//       // 200,
//       model: Gpt4oMiniChatModel(), // GPT-4 오픈
//       // GptTurboChatModel(), // GPT-3.5 Turbo
//     );

//     try {
//       final response = await openAI.onChatCompletion(request: request);
//       setState(() {
//         questionAnswers[0]
//             .answer!
//             .write(response?.choices.first.message?.content ?? "No response");
//         questionAnswers[0].isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         questionAnswers[0].answer!.write("Error occurred: $error");
//         questionAnswers[0].isLoading = false;
//       });
//     }
//   }

//   @override
//   void dispose() {
//     msgController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('ChatGPT'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.delete),
//             onPressed: () {
//               setState(() {
//                 questionAnswers.clear();
//               });
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               reverse: true,
//               controller: scrollController,
//               itemCount: questionAnswers.length,
//               itemBuilder: (context, index) {
//                 return ChatMessageWidget(
//                   data: questionAnswers[index],
//                   isLoading: questionAnswers[index].isLoading == true,
//                 );
//               },
//             ),
//           ),
//           _buildMessageInput(),
//         ],
//       ),
//     );
//   }

//   // 메시지 입력 필드
//   Widget _buildMessageInput() {
//     return Padding(
//       padding: EdgeInsets.all(16),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: msgController,
//               decoration: InputDecoration(
//                 hintText: "Ask ChatGPT...",
//                 border: OutlineInputBorder(),
//               ),
//               onSubmitted: (_) => sendMessage(),
//             ),
//           ),
//           SizedBox(width: 8),
//           IconButton(
//             icon: Icon(Icons.send),
//             onPressed: sendMessage,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ChattingScreen extends StatefulWidget {
//   static String tag = '/chatgpt';
//   final bool isDirect;

//   ChattingScreen({this.isDirect = false});

//   @override
//   _ChattingScreenState createState() => _ChattingScreenState();
// }

// class _ChattingScreenState extends State<ChattingScreen> {
//   // GPT API 및 Speech-to-Text 초기화
//   ChatGpt chatGpt = ChatGpt(apiKey: getStringAsync(CHAT_GPT_API_KEY));
//   SpeechToText speech = SpeechToText();

//   // 컨트롤러 및 상태 변수
//   ScrollController scrollController = ScrollController();
//   TextEditingController msgController = TextEditingController();
//   StreamSubscription<StreamCompletionResponse>? streamSubscription;
//   final List<QuestionAnswerModel> questionAnswers = [];
//   List<String> chipList = ['Definitions', 'Synonyms', 'Antonyms'];

//   int selectedIndex = -1;
//   int selectedChatGPTModel = 0;
//   bool isShowOption = false;
//   String selectedText = '';
//   String question = '';

//   @override
//   void initState() {
//     super.initState();
//     _initializeSpeech();
//   }

//   // Speech-to-Text 초기화
//   Future<void> _initializeSpeech() async {
//     await speech.initialize(onError: _errorListener, onStatus: _statusListener);
//   }

//   // 음성 인식 시작
//   void startListening() {
//     speech.listen(onResult: _resultListener);
//     setState(() {});
//   }

//   // 음성 인식 종료
//   void stopListening() {
//     speech.stop();
//     setState(() {});
//   }

//   // 음성 인식 결과 처리
//   void _resultListener(SpeechRecognitionResult result) {
//     msgController.text = "${result.recognizedWords.capitalizeFirstLetter()} ?";
//     setState(() {});
//   }

//   // 음성 인식 오류 처리
//   void _errorListener(SpeechRecognitionError error) {
//     log("Speech Error: ${error.errorMsg}");
//   }

//   // 음성 인식 상태 처리
//   void _statusListener(String status) {
//     log("Speech Status: $status");
//   }

//   // 메시지 전송 처리
//   void sendMessage() async {
//     if (msgController.text.trim().isEmpty) return;

//     hideKeyboard(context);

//     question = selectedText.isNotEmpty
//         ? "$selectedText ${msgController.text}"
//         : msgController.text;

//     // 질문 추가
//     questionAnswers.insert(
//         0,
//         QuestionAnswerModel(
//             question: question, answer: StringBuffer(), isLoading: true));
//     msgController.clear();
//     setState(() {});

//     // GPT 요청
//     ChatCompletionRequest request = ChatCompletionRequest(
//       stream: true,
//       maxTokens: 4000,
//       messages: [Message(role: Role.user.name, content: question)],
//       model: selectedChatGPTModel == 0
//           ? ChatGptModel.gpt35Turbo.modelName
//           : ChatGptModel.gpt4.modelName,
//     );
//     await _chatStreamResponse(request);
//     questionAnswers[0].isLoading = false;
//     setState(() {});
//   }

//   // GPT 스트림 응답 처리
//   Future<void> _chatStreamResponse(ChatCompletionRequest request) async {
//     streamSubscription?.cancel();
//     try {
//       final stream = await chatGpt.createChatCompletionStream(request);
//       streamSubscription = stream?.listen((event) {
//         if (event.streamMessageEnd) {
//           streamSubscription?.cancel();
//         } else {
//           questionAnswers.first.answer!
//               .write(event.choices?.first.delta?.content ?? "");
//         }
//         setState(() {});
//       });
//     } catch (error) {
//       log("ChatGPT Error: $error");
//       questionAnswers.first.answer!
//           .write("Error: Too many requests, please try again later.");
//       setState(() {});
//     }
//   }

//   // 대화 초기화
//   void clearConversations() {
//     showConfirmDialogCustom(
//       context,
//       title: '대화를 초기화하시겠습니까?',
//       positiveText: '예',
//       negativeText: '아니오',
//       onAccept: (p0) => setState(() => questionAnswers.clear()),
//     );
//   }

//   // 대화 내용 공유
//   void shareConversation(BuildContext context) {
//     String conversation = questionAnswers
//         .map((e) => "Q: ${e.question}\nA: ${e.answer}")
//         .join("\n\n");
//     Share.share(conversation);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('ChatGPT'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.restart_alt),
//             onPressed: clearConversations,
//           ),
//           IconButton(
//             icon: Icon(Icons.share),
//             onPressed: questionAnswers.isNotEmpty
//                 ? () => shareConversation(context)
//                 : null,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: questionAnswers.isNotEmpty
//                 ? ListView.builder(
//                     reverse: true,
//                     controller: scrollController,
//                     itemCount: questionAnswers.length,
//                     itemBuilder: (_, index) {
//                       return ChatMessageWidget(
//                         data: questionAnswers[index],
//                         isLoading: questionAnswers[index].isLoading == true,
//                       );
//                     },
//                   )
//                 : Center(child: Text("대화가 없습니다.")),
//           ),
//           _buildMessageInput(),
//         ],
//       ),
//     );
//   }

//   // 메시지 입력 필드
//   Widget _buildMessageInput() {
//     return Padding(
//       padding: EdgeInsets.all(16),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: msgController,
//               decoration: InputDecoration(hintText: "메시지를 입력하세요..."),
//               onSubmitted: (_) => sendMessage(),
//             ),
//           ),
//           IconButton(
//             icon: Icon(Icons.send),
//             onPressed: sendMessage,
//           ),
//         ],
//       ),
//     );
//   }
// }

class ChatMessageWidget extends StatelessWidget {
  final QuestionAnswerModel data;
  final bool isLoading;

  ChatMessageWidget({required this.data, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          margin: EdgeInsets.only(top: 3.0, bottom: 3.0, right: 0, left: 50),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: SelectableText(
            data.smartCompose?.isNotEmpty == true
                ? 'Q: ${data.question.splitAfter('of ')}'
                : 'Q: ${data.question}',
            style: TextStyle(fontSize: 14),
          ),
        ),
        16.height,
        if (isLoading) Center(child: CircularProgressIndicator()),
        if (!isLoading && data.answer?.isNotEmpty == true)
          Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: EdgeInsets.all(16),
                  margin: EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 0, right: 70),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText('A: ${data.answer}',
                          style: TextStyle(fontSize: 14, color: Colors.white)),
                      8.height,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "ChatGPT",
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                          8.width,
                          Icon(Icons.share, size: 14, color: Colors.white),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

// class ChattingScreen extends StatefulWidget {
//   static String tag = '/chatgpt';

//   final bool isDirect;

//   ChattingScreen({this.isDirect = false});

//   @override
//   _ChattingScreenState createState() => _ChattingScreenState();
// }

// class _ChattingScreenState extends State<ChattingScreen> {
//   ChatGpt chatGpt = ChatGpt(apiKey: getStringAsync(CHAT_GPT_API_KEY));

//   ScrollController scrollController = ScrollController();

//   TextEditingController msgController = TextEditingController();

//   SpeechToText speech = SpeechToText();

//   StreamSubscription<StreamCompletionResponse>? streamSubscription;

//   final List<QuestionAnswerModel> questionAnswers = [];
//   List<String> chipList = [
//     'Definitions',
//     'Synonyms',
//     'Antonyms',
//   ];

//   int adCount = 0;
//   int selectedIndex = -1;
//   int selectedChatGPTModel = 0;

//   String lastError = "";
//   String lastStatus = "";
//   String selectedText = '';
//   String question = '';

//   bool isBannerLoad = false;
//   bool isShowOption = false;
//   bool isSelectedIndex = false;
//   bool isScroll = false;

//   // InterstitialAd? interstitialAd;
//   // BannerAd? myBanner;

//   @override
//   void initState() {
//     super.initState();
//     init();
//     initSpeechState();
//   }

//   void init() async {
//     afterBuildCreated(() {
//       setStatusBarColor(
//         // appStore.isDarkModeOn ? replyMsgBgColor :
//         Colors.white,
//       );
//     });

//     if (isMobile) {
//       // _createInterstitialAd();

//       // myBanner = loadBannerAd()..load();
//     }
//   }

//   Future<void> initSpeechState() async {
//     await speech.initialize(onError: errorListener, onStatus: statusListener);
//   }

//   void startListening() {
//     lastError = "";
//     speech.listen(onResult: resultListener, pauseFor: Duration(seconds: 4));

//     setState(() {});
//   }

//   void stopListening() {
//     speech.stop();
//     setState(() {});
//   }

//   void cancelListening() {
//     speech.cancel();
//     setState(() {});
//   }

//   void resultListener(SpeechRecognitionResult result) {
//     log('Speech result=== $result');
//     log('Speech result=== ${result.recognizedWords.capitalizeFirstLetter()}');
//     msgController.text = "${result.recognizedWords.capitalizeFirstLetter()} ?";
//     setState(() {});
//   }

//   void errorListener(SpeechRecognitionError error) {
//     setState(() {
//       lastError = "${error.errorMsg} - ${error.permanent}";
//     });
//   }

//   void statusListener(String status) {
//     setState(() {
//       lastStatus = "$status";
//     });
//   }

//   // BannerAd loadBannerAd() {
//   //   return BannerAd(
//   //     adUnitId: getBannerAdUnitId()!,
//   //     size: AdSize.banner,
//   //     request: AdRequest(),
//   //     listener: BannerAdListener(onAdLoaded: (ad) {
//   //       isBannerLoad = true;
//   //       setState(() {});
//   //     }),
//   //   );
//   // }

//   // void _createInterstitialAd() {
//   //   InterstitialAd.load(
//   //     adUnitId: getInterstitialAdUnitId(),
//   //     adLoadCallback: InterstitialAdLoadCallback(
//   //       onAdLoaded: (InterstitialAd ad) {
//   //         print('$ad loaded');
//   //         interstitialAd = ad;
//   //         interstitialAd!.setImmersiveMode(true);
//   //       },
//   //       onAdFailedToLoad: (LoadAdError error) {
//   //         print('InterstitialAd failed to load: $error.');
//   //         interstitialAd = null;
//   //         _createInterstitialAd();
//   //       },
//   //     ),
//   //     request: AdRequest(),
//   //   );
//   // }

//   // void _showInterstitialAd() {
//   //   if (interstitialAd == null) {
//   //     print('Warning: attempt to show interstitial before loaded.');
//   //     return;
//   //   }

//   //   interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
//   //     onAdShowedFullScreenContent: (InterstitialAd ad) =>
//   //         print('ad onAdShowedFullScreenContent.'),
//   //     onAdDismissedFullScreenContent: (InterstitialAd ad) {
//   //       print('$ad onAdDismissedFullScreenContent.');
//   //       ad.dispose();
//   //       _createInterstitialAd();
//   //     },
//   //     onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
//   //       print('$ad onAdFailedToShowFullScreenContent: $error');
//   //       ad.dispose();
//   //       _createInterstitialAd();
//   //     },
//   //   );
//   //   interstitialAd!.show();
//   //   interstitialAd = null;
//   //   adCount = 0;
//   // }

//   @override
//   void setState(fn) {
//     if (mounted) super.setState(fn);
//   }

//   void sendMessage() async {
//     hideKeyboard(context);

//     if (selectedText.isNotEmpty) {
//       question = selectedText + msgController.text;
//       setState(() {});
//     } else {
//       question = msgController.text;
//       setState(() {});
//     }

//     log('QUESTION: $question');
//     setState(() {
//       msgController.clear();
//       questionAnswers.insert(
//           0,
//           QuestionAnswerModel(
//               question: question,
//               answer: StringBuffer(),
//               isLoading: true,
//               smartCompose: selectedText));
//     });

//     ChatCompletionRequest testRequest = ChatCompletionRequest(
//       stream: true,
//       maxTokens: 4000,
//       messages: [Message(role: Role.user.name, content: question)],
//       model: selectedChatGPTModel == 0
//           ? ChatGptModel.gpt35Turbo.modelName
//           : ChatGptModel.gpt4.modelName,
//     );

//     await _chatStreamResponse(testRequest);

//     if (adCount == showAdCount) {
//       // _showInterstitialAd();
//     } else {
//       adCount++;
//     }

//     log("========== AD count $adCount");
//     questionAnswers[0].isLoading = false;
//     setState(() {});
//   }

//   Future<dynamic> _chatStreamResponse(ChatCompletionRequest request) async {
//     streamSubscription?.cancel();

//     try {
//       log('ChatGPT Api Key==== ${chatGpt.apiKey}');
//       final stream = await chatGpt.createChatCompletionStream(request);
//       log("request ${request.messages.map((e) => "${e.role} : : ${e.content}")}");

//       streamSubscription = stream?.listen((event) {
//         setState(() {
//           if (event.streamMessageEnd) {
//             streamSubscription?.cancel();
//           } else {
//             return questionAnswers.first.answer!
//                 .write(event.choices?.first.delta?.content);
//           }
//         });
//       });
//     } catch (error) {
//       setState(() {
//         questionAnswers.first.answer!
//             .write("Too many requests please try again");
//       });
//       log("Error occurred: $error");
//     }
//   }

//   void showDialog() {
//     showConfirmDialogCustom(
//       context,
//       title: 'Do you want to clear the conversations ?',
//       positiveText: 'Yes',
//       positiveTextColor: Colors.white,
//       negativeText: 'No',
//       dialogType: DialogType.CONFIRMATION,
//       onAccept: (p0) {
//         questionAnswers.clear();
//       },
//     );
//   }

//   void share(BuildContext context,
//       {required List<QuestionAnswerModel> questionAnswers, RenderBox? box}) {
//     String getFinalString = questionAnswers
//         .map((e) =>
//             "Q: ${e.question}\nChatGPT: ${e.answer.toString().trim()}\n\n")
//         .join(' ');
//     Share.share(getFinalString,
//         sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size);
//   }

//   @override
//   void dispose() {
//     // setStatusBarColor(appStore.scaffoldBackground!);
//     speech.stop();
//     msgController.dispose();
//     streamSubscription?.cancel();

//     // interstitialAd?.dispose();

//     // myBanner?.dispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: appBarWidget(
//         'ChatGPT',
//         elevation: 0,
//         color:
//             //  appStore.isDarkModeOn ? replyMsgBgColor :
//             transparentColor,
//         backWidget: IconButton(
//           icon: Icon(Icons.arrow_back,
//               color:
//                   //  appStore.isDarkModeOn ? Colors.white :
//                   Colors.black),
//           visualDensity: VisualDensity.compact,
//           onPressed: () {
//             if (widget.isDirect.validate()) {
//               // ProKitLauncher().launch(context,
//               //     isNewTask: true, pageRouteAnimation: PageRouteAnimation.Fade);
//             } else {
//               finish(context);
//             }
//           },
//         ),
//         actions: [
//           CommonIconButton(
//             icon: Icons.restart_alt,
//             toolTip: 'Clear Conversation',
//             onPressed: () {
//               showDialog();
//             },
//           ).visible(questionAnswers.isNotEmpty),
//           isIOS
//               ? Builder(builder: (context) {
//                   return CommonIconButton(
//                     icon: Icons.share,
//                     iconSize: 20,
//                     toolTip: 'Share Conversation',
//                     onPressed: () {
//                       final box = context.findRenderObject() as RenderBox?;
//                       share(context,
//                           questionAnswers: questionAnswers, box: box);
//                     },
//                   ).visible(questionAnswers.isNotEmpty);
//                 })
//               : CommonIconButton(
//                   icon: Icons.share,
//                   iconSize: 20,
//                   toolTip: 'Share Conversation',
//                   onPressed: () {
//                     final box = context.findRenderObject() as RenderBox?;
//                     share(context, questionAnswers: questionAnswers, box: box);
//                   },
//                 ).visible(questionAnswers.isNotEmpty),
//           PopupMenuButton(
//             onSelected: (value) {
//               hideKeyboard(context);
//               if (selectedChatGPTModel != value) {
//                 selectedChatGPTModel = value;
//                 setState(() {});
//               }
//             },
//             icon: Icon(Icons.more_vert,
//                 color:
//                     //  appStore.isDarkModeOn ? Colors.white :
//                     Colors.black),
//             itemBuilder: (context) {
//               return [
//                 PopupMenuItem(
//                   value: 0,
//                   child: SettingItemWidget(
//                     title: 'GPT-3.5',
//                     titleTextStyle: primaryTextStyle(
//                         color:
//                             selectedChatGPTModel == 0 ? appColorPrimary : null),
//                     subTitle: 'Fastest',
//                     subTitleTextStyle: secondaryTextStyle(
//                         color:
//                             selectedChatGPTModel == 0 ? appColorPrimary : null),
//                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     leading: Image.asset(
//                       ic_gpt3turbo,
//                       height: 20,
//                       width: 20,
//                       color: selectedChatGPTModel == 0
//                           ? appColorPrimary
//                           :
//                           // appStore.isDarkModeOn
//                           //     ? Colors.white
//                           //     :
//                           Colors.black,
//                     ),
//                     trailing:
//                         Icon(Icons.check, size: 18, color: appColorPrimary)
//                             .visible(selectedChatGPTModel == 0),
//                   ),
//                 ),
//                 PopupMenuItem(
//                   value: 1,
//                   child: SettingItemWidget(
//                     title: 'GPT-4',
//                     titleTextStyle: primaryTextStyle(
//                         color:
//                             selectedChatGPTModel == 1 ? appColorPrimary : null),
//                     subTitle: 'Smart and fast',
//                     subTitleTextStyle: secondaryTextStyle(
//                         color:
//                             selectedChatGPTModel == 1 ? appColorPrimary : null),
//                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     leading: Image.asset(
//                       ic_gpt4,
//                       height: 22,
//                       width: 22,
//                       color: selectedChatGPTModel == 1
//                           ? appColorPrimary
//                           :
//                           // appStore.isDarkModeOn
//                           //     ? Colors.white
//                           //     :
//                           Colors.black,
//                     ),
//                     trailing:
//                         Icon(Icons.check, size: 18, color: appColorPrimary)
//                             .visible(selectedChatGPTModel == 1),
//                   ),
//                 )
//               ];
//             },
//           ),
//         ],
//       ),
//       bottomSheet: VoiceSearchComponent().visible(speech.isListening),
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               image: DecorationImage(
//                 image: Image.asset(chat_default_bg_image).image,
//                 fit: BoxFit.cover,
//                 colorFilter:
//                     // appStore.isDarkModeOn
//                     //     ? ColorFilter.mode(
//                     //         context.scaffoldBackgroundColor, BlendMode.multiply)
//                     //     :
//                     ColorFilter.mode(
//                   chatGPT_chatScreen_colorFiler.withAlpha(180),
//                   BlendMode.overlay,
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             height: context.height(),
//             width: context.width(),
//             margin: EdgeInsets.only(
//                 bottom: 66 +
//                     // (isBannerLoad ? AdSize.banner.height : 0) +
//                     (isShowOption ? 50 : 0)),
//             padding: EdgeInsets.only(left: 16, right: 16),
//             child: ListView.separated(
//               separatorBuilder: (_, i) => Divider(color: Colors.transparent),
//               reverse: true,
//               padding: EdgeInsets.only(bottom: 8, top: 16),
//               controller: scrollController,
//               itemCount: questionAnswers.length,
//               itemBuilder: (_, index) {
//                 QuestionAnswerModel data = questionAnswers[index];

//                 String answer = data.answer.toString().trim();

//                 return ChatMessageWidget(
//                     answer: answer,
//                     data: data,
//                     isLoading: data.isLoading.validate());
//               },
//             ),
//           ),
//           if (questionAnswers.validate().isEmpty)
//             EmptyScreen(
//               isScroll: isScroll,
//               onTap: (value) {
//                 msgController.text = value;
//                 setState(() {});
//               },
//             ).center(),
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Column(
//               children: [
//                 if (isShowOption)
//                   Wrap(
//                     spacing: 16,
//                     children: List.generate(chipList.length, (index) {
//                       return GestureDetector(
//                         onTap: () {
//                           if (index == selectedIndex) {
//                             isSelectedIndex = !isSelectedIndex;
//                           }

//                           selectedIndex = index;

//                           if (isSelectedIndex && index == selectedIndex) {
//                             selectedText = '${chipList[index]} of ';
//                           } else {
//                             selectedText = '';
//                           }

//                           setState(() {});
//                         },
//                         child: Container(
//                           padding:
//                               EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                           decoration: boxDecorationDefault(
//                             borderRadius: radius(20),
//                             color:
//                                 //  appStore.isDarkModeOn
//                                 //     ? (index == selectedIndex && isSelectedIndex)
//                                 //         ? Colors.white
//                                 //         : replyMsgBgColor.withAlpha(90)
//                                 //     :
//                                 (index == selectedIndex && isSelectedIndex)
//                                     ? Colors.white
//                                     : appColorPrimary.withAlpha(20),
//                           ),
//                           child: Text(chipList[index],
//                               style: primaryTextStyle(
//                                 size: 14,
//                                 color:
//                                     //  appStore.isDarkModeOn
//                                     //     ? (index == selectedIndex &&
//                                     //             isSelectedIndex)
//                                     //         ? Colors.black
//                                     //         : Colors.white
//                                     //     :
//                                     appColorPrimary,
//                               )),
//                         ),
//                       );
//                     }),
//                   ),
//                 16.height,
//                 Row(
//                   children: [
//                     AppTextField(
//                       textFieldType: TextFieldType.MULTILINE,
//                       controller: msgController,
//                       minLines: 1,
//                       maxLines: 5,
//                       cursorColor:
//                           // appStore.isDarkModeOn ? Colors.white :
//                           Colors.black,
//                       keyboardType: TextInputType.multiline,
//                       decoration: inputDecoration(
//                         context,
//                         label: 'How can i help you!...',
//                         prefixIcon: IconButton(
//                           icon: Icon(Icons.mic,
//                               color:
//                                   // appStore.isDarkModeOn ? Colors.grey :
//                                   null),
//                           onPressed: () {
//                             startListening();
//                           },
//                         ),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             isShowOption
//                                 ? Icons.keyboard_arrow_down
//                                 : Icons.keyboard_arrow_up,
//                             color:
//                                 // appStore.isDarkModeOn ? Colors.grey :
//                                 null,
//                           ),
//                           onPressed: () {
//                             isShowOption = !isShowOption;

//                             if (isShowOption == false) {
//                               isSelectedIndex = false;
//                               selectedText = '';
//                             }

//                             setState(() {});
//                           },
//                         ),
//                       ),
//                       onFieldSubmitted: (s) {
//                         sendMessage();
//                       },
//                       onTap: () {
//                         isScroll = true;
//                         setState(() {});
//                       },
//                     ).expand(),
//                     16.width,
//                     Container(
//                       decoration: boxDecorationDefault(
//                         shape: BoxShape.circle,
//                         color: appColorPrimary,
//                         boxShadow: defaultBoxShadow(
//                             blurRadius: 0, shadowColor: Colors.transparent),
//                       ),
//                       child: IconButton(
//                         icon: Icon(Icons.send, size: 16, color: Colors.white),
//                         onPressed: () {
//                           if (msgController.text.isNotEmpty) {
//                             sendMessage();
//                           }
//                         },
//                       ),
//                     ),
//                   ],
//                 ).paddingSymmetric(horizontal: 16),
//                 16.height,
//                 // if (isMobile)
//                 //   AdWidget(ad: myBanner!).withSize(
//                 //       width: myBanner!.size.width.toDouble(),
//                 //       height: isIOS
//                 //           ? myBanner!.size.height.toDouble()
//                 //           : isBannerLoad
//                 //               ? 50
//                 //               : 0),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
