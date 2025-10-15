// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
// import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'package:lms_app/constants/app_constants.dart';
import 'package:logger/logger.dart';
import 'dynamic_quote_builder_model.dart';
export 'dynamic_quote_builder_model.dart';
import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:calendar_view/calendar_view.dart';

class DynamicQuoteBuilderWidget extends StatefulWidget {
  const DynamicQuoteBuilderWidget({super.key});

  @override
  State<DynamicQuoteBuilderWidget> createState() =>
      _DynamicQuoteBuilderWidgetState();
}

class _DynamicQuoteBuilderWidgetState extends State<DynamicQuoteBuilderWidget> {
  late DynamicQuoteBuilderModel _model;
  late OpenAI openAI;
  TextEditingController msgController = TextEditingController();
  final List<Map<String, String>> messages = [];
  final Map<String, List<String>> categoryPrompts = {
    "웹사이트": [
      "어떤 유형의 웹사이트가 필요하신가요?",
      "전자상거래 기능이 필요하신가요?",
      "예상 예산은 얼마인가요?",
      "디자인 스타일에 대한 선호도가 있으신가요?",
      "사이트 구축 완료 희망 날짜는 언제인가요?"
    ],
    "모바일 앱": [
      "어떤 플랫폼(Android, iOS, 또는 둘 다)을 지원해야 하나요?",
      "앱의 주요 기능은 무엇인가요?",
      "앱 출시 희망 날짜는 언제인가요?",
      "앱 내 결제 기능이 필요한가요?",
      "사용자 인증이 필요한가요? (예: 소셜 로그인)"
    ],
    "마케팅": [
      "타겟 고객층은 누구인가요?",
      "캠페인에 사용할 수 있는 예산은 얼마인가요?",
      "콘텐츠 제작 서비스가 필요하신가요?",
      "주요 마케팅 채널(예: 소셜 미디어, 이메일 등)은 무엇인가요?",
      "캠페인 기간은 얼마나 되나요?"
    ],
    "디자인": [
      "어떤 디자인 작업이 필요하신가요? (예: 로고, 브랜딩, 웹 디자인 등)",
      "디자인 스타일에 대한 특정 요구사항이 있나요?",
      "디자인 완료 희망 날짜는 언제인가요?",
      "참고할 만한 디자인 레퍼런스가 있으신가요?",
      "출력물 형식(예: JPG, PDF, PSD 등)이 있나요?"
    ],
    "컨설팅": [
      "컨설팅이 필요한 주요 주제는 무엇인가요?",
      "현재 직면한 주요 문제나 과제가 무엇인가요?",
      "프로젝트 예산은 얼마인가요?",
      "컨설팅 완료를 희망하는 날짜는 언제인가요?",
      "팀의 주요 목표와 성공 지표는 무엇인가요?"
    ],
  };

  // final Map<String, List<String>> categoryPrompts = {
  //   "Website": [
  //     "What type of website do you need?",
  //     "Do you require e-commerce functionality?",
  //     "What is your estimated budget?"
  //   ],
  //   "Mobile App": [
  //     "What platform should the app support?",
  //     "What is the primary functionality of the app?",
  //     "How soon do you need the app?"
  //   ],
  //   "Marketing": [
  //     "What is your target audience?",
  //     "What is your campaign budget?",
  //     "Do you need content creation services?"
  //   ],
  // };

  String selectedCategory = "웹사이트";
  // "Website";

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DynamicQuoteBuilderModel());
    openAI = OpenAI.instance.build(
      token: kToken,
      //  "your-api-key", // OpenAI API 키 입력
      baseOption: HttpSetup(receiveTimeout: const Duration(seconds: 15)),
      enableLog: true,
    );
  }

  @override
  void dispose() {
    _model.maybeDispose();
    msgController.dispose();
    super.dispose();
  }

  void sendMessage() async {
    if (msgController.text.trim().isEmpty) return;

    final question = msgController.text.trim();
    msgController.clear();

    // 선택된 카테고리의 초기 프롬프트를 단일 문자열로 변환
    final initialPrompt = (categoryPrompts[selectedCategory] ?? [])
        .join("\n"); // 문자열 배열을 개행으로 구분하여 하나의 문자열로 변환

    // 이전 대화 내용 및 카테고리 프롬프트 포함
    final chatHistory = [
      {"role": "system", "content": initialPrompt},
      ...messages.reversed,
    ];

    chatHistory.insert(0, {
      "role": "user",
      "content": '''
출력 형식은 JSON 형식으로 제공하도록 하겠습니다.
{
  "message": "String", // 출력 메시지
  "emitted_dates": List<String> // 매칭된 날짜 목록 ("YYYY-MM-DD" 형식)
}
'''
    });

    setState(() {
      messages.insert(0, {
        "role": "user",
        "content": question
//         +
//             '''
// 출력 형식은 JSON 형식으로 제공하도록 하겠습니다.
// {
//   "message": "String", // 출력 메시지
//   "emitted_dates": List<String> // 매칭된 날짜 목록 ("YYYY-MM-DD" 형식)
// }
// '''
      });
    });

    final request = ChatCompleteText(
      messages: chatHistory,
      // messages.reversed.toList(),
      maxToken: 2000,
      model: Gpt4oMiniChatModel(),
    );

    try {
      final response = await openAI.onChatCompletion(request: request);
      final answer = response?.choices.first.message?.content ?? "No response";
      Logger().i("Answer: $answer");

      setState(() {
        messages.insert(0, {"role": "assistant", "content": answer});
      });

      processAllMatchedDates(answer);

      // // 특정 날짜 패턴이 응답에 포함되었는지 확인
      // final datePattern = RegExp(r'\d{4}-\d{2}-\d{2}');
      // final allDatePatterns = RegExp(
      //     r'(\d{4}-\d{2}-\d{2})|(\d{4}/\d{2}/\d{2})|(\d{4}\.\d{2}\.\d{2})|(\d{4}년\s*\d{1,2}월\s*\d{1,2}일)|(\d{1,2}(?:st|nd|rd|th)?\s+(January|February|March|April|May|June|July|August|September|October|November|December)\s+\d{4})|(today|tomorrow|yesterday|next week|next month|next year|in \d+ days|in \d+ weeks|in \d+ months)');

      // final match = allDatePatterns.firstMatch(answer.trim().toLowerCase());
      // // datePattern.firstMatch(answer);

      // Logger().i("Match: $match");

      // if (match != null) {
      //   handleDateParsing(match.group(0)!);
      //   // final selectedDate = match.group(0)!; // 매칭된 날짜
      //   // addEventToCalendar(selectedDate, "New Event from Chat");
      // }
    } catch (error) {
      setState(() {
        messages.insert(0, {"role": "assistant", "content": "Error: $error"});
      });
    }
  }

  void processAllMatchedDates(String answer) {
    final allDatePatterns = RegExp(
        r'(\d{4}-\d{2}-\d{2})|(\d{4}/\d{2}/\d{2})|(\d{4}\.\d{2}\.\d{2})|(\d{4}년\s*\d{1,2}월\s*\d{1,2}일)|(\d{1,2}(?:st|nd|rd|th)?\s+(January|February|March|April|May|June|July|August|September|October|November|December)\s+\d{4})|(today|tomorrow|yesterday|next week|next month|next year|in \d+ days|in \d+ weeks|in \d+ months)');

    final matches = allDatePatterns.allMatches(answer.trim().toLowerCase());

    Logger().i("Matched Dates: ${matches.map((m) => m.group(0)).toList()}");

    for (final match in matches) {
      final matchedDate = match.group(0)!;
      handleDateParsing(matchedDate);
    }
  }

  // void sendMessage() async {
  //   if (msgController.text.trim().isEmpty) return;

  //   final question = msgController.text.trim();
  //   msgController.clear();

  //   // 선택된 카테고리의 초기 프롬프트를 단일 문자열로 변환
  //   final initialPrompt = (categoryPrompts[selectedCategory] ?? [])
  //       .join("\n"); // 문자열 배열을 개행으로 구분하여 하나의 문자열로 변환

  //   // 이전 대화 내용 및 카테고리 프롬프트 포함
  //   final chatHistory = [
  //     {"role": "system", "content": initialPrompt},
  //     ...messages.reversed,
  //   ];

  //   setState(() {
  //     messages.insert(0, {"role": "user", "content": question});
  //   });

  //   final request = ChatCompleteText(
  //     messages: chatHistory,
  //     maxToken: 2000,
  //     model: Gpt4oMiniChatModel(), // GPT-4 오픈AI 모델
  //   );

  //   try {
  //     final response = await openAI.onChatCompletion(request: request);
  //     final answer = response?.choices.first.message?.content ?? "No response";

  //     setState(() {
  //       messages.insert(0, {"role": "assistant", "content": answer});
  //     });
  //   } catch (error) {
  //     setState(() {
  //       messages.insert(0, {"role": "assistant", "content": "Error: $error"});
  //     });
  //   }
  // }

  // void sendMessage() async {
  //   if (msgController.text.trim().isEmpty) return;

  //   final question = msgController.text.trim();
  //   msgController.clear();

  //   setState(() {
  //     messages.insert(0, {"role": "user", "content": question});
  //   });

  //   final request = ChatCompleteText(
  //     messages: messages.reversed.toList(),
  //     maxToken: 2000,
  //     model: Gpt4oMiniChatModel(), // GPT-4 오픈AI 모델
  //   );

  //   try {
  //     final response = await openAI.onChatCompletion(request: request);
  //     final answer = response?.choices.first.message?.content ?? "No response";

  //     setState(() {
  //       messages.insert(0, {"role": "assistant", "content": answer});
  //     });
  //   } catch (error) {
  //     setState(() {
  //       messages.insert(0, {"role": "assistant", "content": "Error: $error"});
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('견적 상담'),
        actions: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
            child: Container(
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primary,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  '진행률: 45%',
                  style: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'Inter',
                        color: FlutterFlowTheme.of(context).info,
                        letterSpacing: 0.0,
                      ),
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60.0),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: selectedCategory,
                    onChanged: (String? value) {
                      setState(() {
                        selectedCategory = value!;
                        selectedCategory = value;
                        messages.clear(); // 대화 초기화
                        messages.add({
                          "role": "system",
                          "content": categoryPrompts[selectedCategory]!.first
                        });
                      });
                    },
                    items: categoryPrompts.keys
                        .map((String category) => DropdownMenuItem<String>(
                              value: category,
                              child: Text(category),
                            ))
                        .toList(),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.send,
                  ),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
        child: buildBody(context),
      ),
    );
  }

  // 주간 일정 연동
  Widget buildWeeklyCalendar() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x1A000000),
            offset: Offset(0.0, 2.0),
          )
        ],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildCalendarHeader(context),
            Expanded(child: buildCalendarBody(context)),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }

  Widget buildCalendarHeader(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '주간 일정',
          style: FlutterFlowTheme.of(context).headlineSmall.override(
                fontFamily: 'Inter Tight',
                letterSpacing: 0.0,
              ),
        ),
        Row(
          children: [
            IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: FlutterFlowTheme.of(context).primary,
                size: 20.0,
              ),
              onPressed: () {
                print('이전 주 보기 버튼 클릭');
              },
            ),
            IconButton(
              icon: Icon(
                Icons.arrow_forward_ios,
                color: FlutterFlowTheme.of(context).primary,
                size: 20.0,
              ),
              onPressed: () {
                print('다음 주 보기 버튼 클릭');
              },
            ),
          ],
        ),
      ],
    );
  }

  final EventController _eventController = EventController();

  Widget buildCalendarBody(BuildContext context) {
    return WeekView(
      controller: _eventController,
      onEventTap: (events, date) {
        if (events.isNotEmpty) {
          final event = events.first;
          _navigateToEditEvent(event); // 수정 화면으로 이동
        }
      },
      onDateLongPress: (date) {
        _addNewEvent(date); // 새로운 이벤트 추가
      },
      initialDay: DateTime.now(),
      heightPerMinute: 1, // 시간 단위 높이
      showLiveTimeLineInAllDays: true,
      startHour: 8, // 캘린더 시작 시간
      endHour: 20, // 캘린더 종료 시간
    );
  }

  void addEventToCalendar(DateTime date, String eventName) {
    final event = CalendarEventData(
      date: date,
      event: eventName,
      title: "Generated Event for $date",
    );

    _eventController.add(event);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Event added for ${date.toLocal()}")),
    );
  }

  void handleDuplicateEvents(DateTime selectedDate, String title) {
    final existingEvent = _eventController.getEventsOnDay(selectedDate);
    if (existingEvent.isEmpty) {
      addEventToCalendar(selectedDate, title);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Event for $selectedDate already exists!")),
      );
    }
  }

  // void addEventToCalendar(DateTime date, String eventName) {
  //   final event = CalendarEventData(
  //     date: date,
  //     event: eventName,
  //     title: "Generated Event for $date",
  //   );

  //   _eventController.add(event);

  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(content: Text("Event added for ${date.toLocal()}")),
  //   );
  // }

  void _addNewEvent(DateTime date) async {
    final newEvent = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditEventScreen(
          event: CalendarEventData(date: date, title: ''),
        ),
      ),
    );

    if (newEvent != null) {
      _eventController.add(newEvent); // 새 이벤트 추가
    }
  }

  void _navigateToEditEvent(CalendarEventData event) async {
    final updatedEvent = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditEventScreen(event: event),
      ),
    );

    if (updatedEvent != null) {
      _eventController.remove(event); // 기존 이벤트 삭제
      _eventController.add(updatedEvent); // 수정된 이벤트 추가
    }
  }

  /// 전체 화면 구성
  Widget buildBody(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x1A000000),
            offset: Offset(0.0, 2.0),
          )
        ],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(flex: 2, child: buildWeeklyCalendar()), // 주간 일정
            Expanded(
              flex: 3,
              child: buildChatSection(context),
            ), // 챗봇 대화 섹션
            buildInputSection(context), // 입력창 섹션
            buildFooterButtons(context), // 푸터 버튼 섹션
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }

  void handleDateParsing(String matchedDates) {
    Logger().i("Matched Dates: $matchedDates");
    final dates = matchedDates.split(','); // 다중 날짜를 쉼표로 구분한 예시
    final existingDates = _eventController.events.map((e) => e.date).toSet();

    for (final dateString in dates) {
      DateTime? selectedDate;

      try {
        if (RegExp(r'\d{4}-\d{2}-\d{2}').hasMatch(dateString)) {
          // ISO 형식
          selectedDate = DateTime.parse(dateString);
        } else if (RegExp(r'\d{4}/\d{2}/\d{2}').hasMatch(dateString)) {
          // 슬래시 형식
          selectedDate = DateTime.parse(dateString.replaceAll('/', '-'));
        } else if (RegExp(r'\d{4}\.\d{2}\.\d{2}').hasMatch(dateString)) {
          // 점 형식
          selectedDate = DateTime.parse(dateString.replaceAll('.', '-'));
        } else if (RegExp(r'\d{4}년\s*\d{1,2}월\s*\d{1,2}일')
            .hasMatch(dateString)) {
          // 한국어 형식
          final koreanDate = RegExp(r'(\d{4})년\s*(\d{1,2})월\s*(\d{1,2})일')
              .firstMatch(dateString)!;
          selectedDate = DateTime(
            int.parse(koreanDate.group(1)!),
            int.parse(koreanDate.group(2)!),
            int.parse(koreanDate.group(3)!),
          );
        } else if (RegExp(
                r'\d{1,2}(?:st|nd|rd|th)?\s+(January|February|March|April|May|June|July|August|September|October|November|December)\s+\d{4}')
            .hasMatch(dateString)) {
          // 영어 월 이름 형식
          final englishDate = RegExp(
                  r'(\d{1,2})(?:st|nd|rd|th)?\s+(January|February|March|April|May|June|July|August|September|October|November|December)\s+(\d{4})')
              .firstMatch(dateString)!;
          final day = int.parse(englishDate.group(1)!);
          final month = {
            "January": 1,
            "February": 2,
            "March": 3,
            "April": 4,
            "May": 5,
            "June": 6,
            "July": 7,
            "August": 8,
            "September": 9,
            "October": 10,
            "November": 11,
            "December": 12,
          }[englishDate.group(2)!]!;
          final year = int.parse(englishDate.group(3)!);
          selectedDate = DateTime(year, month, day);
        }

        if (selectedDate != null && !existingDates.contains(selectedDate)) {
          addEventToCalendar(selectedDate, "New Event from Chat");
        }
      } catch (e) {
        print("Error parsing date: $e");
      }
    }
  }

  // void handleDateParsing(String matchedDate) {
  //   DateTime? selectedDate;

  //   try {
  //     if (RegExp(r'\d{4}-\d{2}-\d{2}').hasMatch(matchedDate)) {
  //       // ISO 형식
  //       selectedDate = DateTime.parse(matchedDate);
  //     } else if (RegExp(r'\d{4}/\d{2}/\d{2}').hasMatch(matchedDate)) {
  //       // 슬래시 형식
  //       selectedDate = DateTime.parse(matchedDate.replaceAll('/', '-'));
  //     } else if (RegExp(r'\d{4}\.\d{2}\.\d{2}').hasMatch(matchedDate)) {
  //       // 점 형식
  //       selectedDate = DateTime.parse(matchedDate.replaceAll('.', '-'));
  //     } else if (RegExp(r'\d{4}년\s*\d{1,2}월\s*\d{1,2}일')
  //         .hasMatch(matchedDate)) {
  //       // 한국어 형식
  //       final koreanDate = RegExp(r'(\d{4})년\s*(\d{1,2})월\s*(\d{1,2})일')
  //           .firstMatch(matchedDate)!;
  //       selectedDate = DateTime(
  //         int.parse(koreanDate.group(1)!),
  //         int.parse(koreanDate.group(2)!),
  //         int.parse(koreanDate.group(3)!),
  //       );
  //     } else if (RegExp(
  //             r'\d{1,2}(?:st|nd|rd|th)?\s+(January|February|March|April|May|June|July|August|September|October|November|December)\s+\d{4}')
  //         .hasMatch(matchedDate)) {
  //       // 영어 월 이름 형식
  //       final englishDate = RegExp(
  //               r'(\d{1,2})(?:st|nd|rd|th)?\s+(January|February|March|April|May|June|July|August|September|October|November|December)\s+(\d{4})')
  //           .firstMatch(matchedDate)!;
  //       final day = int.parse(englishDate.group(1)!);
  //       final month = {
  //         "January": 1,
  //         "February": 2,
  //         "March": 3,
  //         "April": 4,
  //         "May": 5,
  //         "June": 6,
  //         "July": 7,
  //         "August": 8,
  //         "September": 9,
  //         "October": 10,
  //         "November": 11,
  //         "December": 12,
  //       }[englishDate.group(2)!]!;
  //       final year = int.parse(englishDate.group(3)!);
  //       selectedDate = DateTime(year, month, day);
  //     } else if (RegExp(
  //             r'today|tomorrow|yesterday|next week|next month|next year|in \d+ days|in \d+ weeks|in \d+ months')
  //         .hasMatch(matchedDate)) {
  //       // 상대적 날짜
  //       final now = DateTime.now();
  //       if (matchedDate == 'today') {
  //         selectedDate = now;
  //       } else if (matchedDate == 'tomorrow') {
  //         selectedDate = now.add(Duration(days: 1));
  //       } else if (matchedDate == 'yesterday') {
  //         selectedDate = now.subtract(Duration(days: 1));
  //       } else if (matchedDate.startsWith('in ')) {
  //         final number =
  //             int.parse(RegExp(r'\d+').firstMatch(matchedDate)!.group(0)!);
  //         if (matchedDate.contains('days')) {
  //           selectedDate = now.add(Duration(days: number));
  //         } else if (matchedDate.contains('weeks')) {
  //           selectedDate = now.add(Duration(days: number * 7));
  //         } else if (matchedDate.contains('months')) {
  //           selectedDate = DateTime(now.year, now.month + number, now.day);
  //         }
  //       } else if (matchedDate.contains('next week')) {
  //         selectedDate = now.add(Duration(days: 7));
  //       } else if (matchedDate.contains('next month')) {
  //         selectedDate = DateTime(now.year, now.month + 1, now.day);
  //       } else if (matchedDate.contains('next year')) {
  //         selectedDate = DateTime(now.year + 1, now.month, now.day);
  //       }
  //     }

  //     if (selectedDate != null) {
  //       addEventToCalendar(DateFormat('yyyy-MM-dd').format(selectedDate),
  //           "New Event from Chat");
  //       print("Event added on: $selectedDate");
  //     } else {
  //       print("Could not parse date: $matchedDate");
  //     }
  //   } catch (e) {
  //     print("Error parsing date: $e");
  //   }
  // }

  // void addEventToCalendar(String date, String eventName) {
  //   final selectedDate = DateTime.parse(date); // 예: "2025-01-17"

  //   final event = CalendarEventData(
  //     date: selectedDate,
  //     event: eventName,
  //     title: "Generated Quote Event",
  //   );

  //   _eventController.add(event);

  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(content: Text("Event added to calendar for $date")),
  //   );
  // }

  /// 챗봇 대화 섹션
  Widget buildChatSection(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: ListView.builder(
          reverse: true,
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];
            final isBot = message["role"] == "assistant";
            return buildChatBubble(context, message["content"] ?? "", isBot);
          },
        ),
      ),
    );
  }

  /// 챗봇 말풍선 위젯
  Widget buildChatBubble(BuildContext context, String text, bool isBot) {
    return Row(
      mainAxisAlignment:
          isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
      children: [
        Container(
          constraints: BoxConstraints(maxWidth: 280.0),
          margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
          decoration: BoxDecoration(
            color: isBot
                ? FlutterFlowTheme.of(context).secondaryBackground
                : FlutterFlowTheme.of(context).primary,
            borderRadius: BorderRadius.circular(12.0),
          ),
          padding: EdgeInsets.all(12.0),
          child: SelectableText(
            // Text(
            text,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Inter',
                  color: isBot ? null : FlutterFlowTheme.of(context).info,
                ),
          ),
        ),
      ],
    );
  }

  /// 입력창 섹션
  Widget buildInputSection(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: msgController,
              // _model.textController,
              focusNode: _model.textFieldFocusNode,
              autofocus: false,
              textInputAction: TextInputAction.send,
              obscureText: false,
              onFieldSubmitted: (_) => sendMessage(),
              decoration: InputDecoration(
                hintText: '메시지를 입력하세요...',
                hintStyle: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Inter',
                      letterSpacing: 0.0,
                    ),
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                filled: true,
                fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                // suffixIcon: Icon(
                //   Icons.send,
                // ),
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Inter',
                    letterSpacing: 0.0,
                  ),
              validator: _model.textControllerValidator.asValidator(context),
            ),
            // TextField(

            //   controller: msgController,
            //   decoration: InputDecoration(
            //     hintText: '메시지를 입력하세요...',
            //     border: OutlineInputBorder(),

            //   ),
            //   onSubmitted: (_) => sendMessage(),
            // ),
          ),
          IconButton(
            icon: Icon(
              FontAwesomeIcons.paperPlane,
              // Icons.send,
            ),
            onPressed: sendMessage,
          ),
        ],
      ),
    );
  }

  /// 푸터 버튼 섹션
  Widget buildFooterButtons(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          FFButtonWidget(
            onPressed: () {
              print('이전 대화 보기 버튼 클릭');
            },
            text: '이전 대화 보기',
            icon: Icon(
              Icons.history,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 15.0,
            ),
            options: FFButtonOptions(
              width: 120.0,
              height: 36.0,
              padding: EdgeInsets.all(8.0),
              color: FlutterFlowTheme.of(context).secondaryBackground,
              textStyle: FlutterFlowTheme.of(context).labelMedium.override(
                    fontFamily: 'Inter',
                    letterSpacing: 0.0,
                  ),
              elevation: 0.0,
              borderSide: BorderSide(
                color: FlutterFlowTheme.of(context).alternate,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(18.0),
            ),
          ),
          FFButtonWidget(
            onPressed: () {
              print('상세 모드로 전환 버튼 클릭');
            },
            text: '상세 모드로 전환',
            icon: Icon(
              Icons.tune,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 15.0,
            ),
            options: FFButtonOptions(
              width: 120.0,
              height: 36.0,
              padding: EdgeInsets.all(8.0),
              color: FlutterFlowTheme.of(context).secondaryBackground,
              textStyle: FlutterFlowTheme.of(context).labelMedium.override(
                    fontFamily: 'Inter',
                    letterSpacing: 0.0,
                  ),
              elevation: 0.0,
              borderSide: BorderSide(
                color: FlutterFlowTheme.of(context).alternate,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(18.0),
            ),
          ),
        ],
      ),
    );
  }
}

class EditEventScreen extends StatefulWidget {
  final CalendarEventData event;

  const EditEventScreen({required this.event});

  @override
  _EditEventScreenState createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController _titleController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.event.title);
    _selectedDate = widget.event.date;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _saveEvent() {
    final updatedEvent = CalendarEventData(
      date: _selectedDate,
      title: _titleController.text,
      event: widget.event.event, // 기존 이벤트 데이터 유지
    );

    Navigator.pop(context, updatedEvent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('이벤트 수정'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(labelText: '이벤트 제목'),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Text('날짜: ${_selectedDate.toLocal().toString().split(' ')[0]}'),
                Spacer(),
                ElevatedButton(
                  onPressed: () async {
                    final selected = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (selected != null) {
                      setState(() {
                        _selectedDate = selected;
                      });
                    }
                  },
                  child: Text('날짜 선택'),
                ),
              ],
            ),
            Spacer(),
            ElevatedButton(
              onPressed: _saveEvent,
              child: Text('저장'),
            ),
          ],
        ),
      ),
    );
  }
}

// class DynamicQuoteBuilderWidget extends StatefulWidget {
//   const DynamicQuoteBuilderWidget({super.key});

//   @override
//   State<DynamicQuoteBuilderWidget> createState() =>
//       _DynamicQuoteBuilderWidgetState();
// }

// class _DynamicQuoteBuilderWidgetState extends State<DynamicQuoteBuilderWidget> {
//   late DynamicQuoteBuilderModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => DynamicQuoteBuilderModel());

//     _model.textController ??= TextEditingController();
//     _model.textFieldFocusNode ??= FocusNode();
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('견적 상담'),
//         actions: [
//           Padding(
//             padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: FlutterFlowTheme.of(context).primary,
//                 borderRadius: BorderRadius.circular(20.0),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(8.0),
//                 child: Text(
//                   '진행률: 45%',
//                   style: FlutterFlowTheme.of(context).labelMedium.override(
//                         fontFamily: 'Inter',
//                         color: FlutterFlowTheme.of(context).info,
//                         letterSpacing: 0.0,
//                       ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//         child: buildBody(context), // 분리된 buildBody 함수 호출
//       ),
//     );
//   }

//   /// 전체 화면 구성
//   Widget buildBody(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: FlutterFlowTheme.of(context).secondaryBackground,
//         boxShadow: [
//           BoxShadow(
//             blurRadius: 4.0,
//             color: Color(0x1A000000),
//             offset: Offset(
//               0.0,
//               2.0,
//             ),
//             spreadRadius: 0.0,
//           )
//         ],
//         borderRadius: BorderRadius.circular(12.0),
//       ),
//       child: Padding(
//         padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // buildHeaderSection(context), // 헤더 섹션
//             buildChatSection(context), // 챗봇 대화 섹션
//             buildInputSection(context), // 입력창 섹션
//             buildFooterButtons(context), // 푸터 버튼 섹션
//           ].divide(SizedBox(height: 16.0)),
//         ),
//       ),
//     );
//   }

//   /// 헤더 섹션
//   Widget buildHeaderSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: Row(
//         mainAxisSize: MainAxisSize.max,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             '견적 상담',
//             style: FlutterFlowTheme.of(context).headlineSmall.override(
//                   fontFamily: 'Inter Tight',
//                   letterSpacing: 0.0,
//                 ),
//           ),
//           Padding(
//             padding: EdgeInsetsDirectional.fromSTEB(8.0, 12.0, 8.0, 12.0),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: FlutterFlowTheme.of(context).primary,
//                 borderRadius: BorderRadius.circular(20.0),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(8.0),
//                 child: Text(
//                   '진행률: 45%',
//                   style: FlutterFlowTheme.of(context).labelMedium.override(
//                         fontFamily: 'Inter',
//                         color: FlutterFlowTheme.of(context).info,
//                         letterSpacing: 0.0,
//                       ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 챗봇 대화 섹션
//   Widget buildChatSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: Container(
//         width: double.infinity,
//         height: 400.0,
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).primaryBackground,
//           borderRadius: BorderRadius.circular(12.0),
//         ),
//         child: Padding(
//           padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 buildChatBubble(
//                     context, '프로젝트의 예상 기간은 어떻게 되나요?', true), // 챗봇 메시지
//                 buildChatBubble(context, '약 3개월 정도 예상됩니다', false), // 사용자 메시지
//                 buildChatBubble(context, '프로젝트의 규모는 어느 정도인가요?', true), // 챗봇 메시지
//               ].divide(SizedBox(height: 12.0)),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// 챗봇 말풍선 위젯
//   Widget buildChatBubble(BuildContext context, String text, bool isBot) {
//     return Row(
//       mainAxisSize: MainAxisSize.max,
//       mainAxisAlignment:
//           isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
//       children: [
//         Padding(
//           padding: EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 12.0, 8.0),
//           child: Container(
//             constraints: BoxConstraints(maxWidth: 280.0),
//             // width: 280.0,
//             decoration: BoxDecoration(
//               color: isBot
//                   ? FlutterFlowTheme.of(context).secondaryBackground
//                   : FlutterFlowTheme.of(context).primary,
//               borderRadius: BorderRadius.circular(12.0),
//             ),
//             child: Padding(
//               padding: EdgeInsets.all(8.0),
//               child: Text(
//                 text,
//                 style: FlutterFlowTheme.of(context).bodyMedium.override(
//                       fontFamily: 'Inter',
//                       color: isBot ? null : FlutterFlowTheme.of(context).info,
//                       letterSpacing: 0.0,
//                     ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   /// 입력창 섹션
//   Widget buildInputSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).primaryBackground,
//           borderRadius: BorderRadius.circular(12.0),
//         ),
//         child: Padding(
//           padding: EdgeInsets.all(12.0),
//           child: Row(
//             mainAxisSize: MainAxisSize.max,
//             children: [
//               Expanded(
//                 child: TextFormField(
//                   controller: _model.textController,
//                   focusNode: _model.textFieldFocusNode,
//                   autofocus: false,
//                   textInputAction: TextInputAction.send,
//                   obscureText: false,
//                   decoration: InputDecoration(
//                     hintText: '메시지를 입력하세요...',
//                     hintStyle: FlutterFlowTheme.of(context).bodyLarge.override(
//                           fontFamily: 'Inter',
//                           letterSpacing: 0.0,
//                         ),
//                     enabledBorder: InputBorder.none,
//                     focusedBorder: InputBorder.none,
//                     errorBorder: InputBorder.none,
//                     focusedErrorBorder: InputBorder.none,
//                     filled: true,
//                     fillColor: FlutterFlowTheme.of(context).secondaryBackground,
//                     suffixIcon: Icon(
//                       Icons.send,
//                     ),
//                   ),
//                   style: FlutterFlowTheme.of(context).bodyMedium.override(
//                         fontFamily: 'Inter',
//                         letterSpacing: 0.0,
//                       ),
//                   validator:
//                       _model.textControllerValidator.asValidator(context),
//                 ),
//               ),
//             ].divide(SizedBox(width: 12.0)),
//           ),
//         ),
//       ),
//     );
//   }

//   /// 푸터 버튼 섹션
//   Widget buildFooterButtons(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: Row(
//         mainAxisSize: MainAxisSize.max,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           FFButtonWidget(
//             onPressed: () {
//               print('이전 대화 보기 버튼 클릭');
//             },
//             text: '이전 대화 보기',
//             icon: Icon(
//               Icons.history,
//               color: FlutterFlowTheme.of(context).secondaryText,
//               size: 15.0,
//             ),
//             options: FFButtonOptions(
//               width: 120.0,
//               height: 36.0,
//               padding: EdgeInsets.all(8.0),
//               color: FlutterFlowTheme.of(context).secondaryBackground,
//               textStyle: FlutterFlowTheme.of(context).labelMedium.override(
//                     fontFamily: 'Inter',
//                     letterSpacing: 0.0,
//                   ),
//               elevation: 0.0,
//               borderSide: BorderSide(
//                 color: FlutterFlowTheme.of(context).alternate,
//                 width: 1.0,
//               ),
//               borderRadius: BorderRadius.circular(18.0),
//             ),
//           ),
//           FFButtonWidget(
//             onPressed: () {
//               print('상세 모드로 전환 버튼 클릭');
//             },
//             text: '상세 모드로 전환',
//             icon: Icon(
//               Icons.tune,
//               color: FlutterFlowTheme.of(context).secondaryText,
//               size: 15.0,
//             ),
//             options: FFButtonOptions(
//               width: 120.0,
//               height: 36.0,
//               padding: EdgeInsets.all(8.0),
//               color: FlutterFlowTheme.of(context).secondaryBackground,
//               textStyle: FlutterFlowTheme.of(context).labelMedium.override(
//                     fontFamily: 'Inter',
//                     letterSpacing: 0.0,
//                   ),
//               elevation: 0.0,
//               borderSide: BorderSide(
//                 color: FlutterFlowTheme.of(context).alternate,
//                 width: 1.0,
//               ),
//               borderRadius: BorderRadius.circular(18.0),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class DynamicQuoteBuilderWidget extends StatefulWidget {
//   /// 1. **챗봇 인터페이스**: 화면 중앙에 챗봇 창이 위치하며, 사용자와의 대화가 말풍선 형태로 표시됩니다.
//   ///
//   /// 2. **질문 표시**: 챗봇이 필수 질문과 옵션 질문을 순차적으로 출력하며, 질문은 카테고리에 따라 자동으로 변경됩니다.
//   ///
//   /// 3. **답변 입력 옵션**: 질문 아래에는 텍스트 입력창과 드롭다운, 라디오 버튼 등 다양한 응답 방식이 제공되어 사용자가 편리하게
//   /// 답변할 수 있습니다.
//   ///
//   /// 4. **진행률 업데이트**: 사용자가 답변을 입력할 때마다 챗봇 상단에 진행률이 숫자와 %로 표시되며, 실시간으로 업데이트됩니다.
//   ///
//   /// 5. **미리보기와 연결**: 사용자가 입력한 답변은 실시간으로 우측의 견적서 미리보기에 반영되어 변화 과정을 즉시 확인할 수
//   /// 있습니다.
//   ///
//   /// 6. **질문 히스토리 확인**: 챗봇 창 하단에 이전 질문과 답변 내역을 확인할 수 있는 히스토리 버튼이 있어, 과거 답변을 쉽게
//   /// 수정할 수 있습니다.
//   ///
//   /// 7. **옵션 질문 추천**: 챗봇이 사용자의 답변 흐름에 따라 관련 옵션 질문을 추천하며, 선택 여부를 묻습니다.
//   ///
//   /// 8. **모드 전환 안내**: 사용자가 빠른 견적서와 세세한 견적서 모드를 전환할 수 있도록 챗봇이 중간에 안내 메시지를 제공합니다.
//   const DynamicQuoteBuilderWidget({super.key});

//   @override
//   State<DynamicQuoteBuilderWidget> createState() =>
//       _DynamicQuoteBuilderWidgetState();
// }

// class _DynamicQuoteBuilderWidgetState extends State<DynamicQuoteBuilderWidget> {
//   late DynamicQuoteBuilderModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => DynamicQuoteBuilderModel());

//     _model.textController ??= TextEditingController();
//     _model.textFieldFocusNode ??= FocusNode();
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).secondaryBackground,
//           boxShadow: [
//             BoxShadow(
//               blurRadius: 4.0,
//               color: Color(0x1A000000),
//               offset: Offset(
//                 0.0,
//                 2.0,
//               ),
//               spreadRadius: 0.0,
//             )
//           ],
//           borderRadius: BorderRadius.circular(12.0),
//         ),
//         child: Padding(
//           padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.max,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       '견적 상담',
//                       style:
//                           FlutterFlowTheme.of(context).headlineSmall.override(
//                                 fontFamily: 'Inter Tight',
//                                 letterSpacing: 0.0,
//                               ),
//                     ),
//                     Padding(
//                       padding:
//                           EdgeInsetsDirectional.fromSTEB(8.0, 12.0, 8.0, 12.0),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: FlutterFlowTheme.of(context).primary,
//                           borderRadius: BorderRadius.circular(20.0),
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.all(8.0),
//                           child: Text(
//                             '진행률: 45%',
//                             style: FlutterFlowTheme.of(context)
//                                 .labelMedium
//                                 .override(
//                                   fontFamily: 'Inter',
//                                   color: FlutterFlowTheme.of(context).info,
//                                   letterSpacing: 0.0,
//                                 ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//                 child: Container(
//                   width: double.infinity,
//                   height: 400.0,
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).primaryBackground,
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                   child: Padding(
//                     padding:
//                         EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Row(
//                             mainAxisSize: MainAxisSize.max,
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Padding(
//                                 padding: EdgeInsetsDirectional.fromSTEB(
//                                     12.0, 8.0, 12.0, 8.0),
//                                 child: Container(
//                                   width: 280.0,
//                                   decoration: BoxDecoration(
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryBackground,
//                                     borderRadius: BorderRadius.circular(12.0),
//                                   ),
//                                   child: Padding(
//                                     padding: EdgeInsets.all(8.0),
//                                     child: Text(
//                                       '프로젝트의 예상 기간은 어떻게 되나요?',
//                                       style: FlutterFlowTheme.of(context)
//                                           .bodyMedium
//                                           .override(
//                                             fontFamily: 'Inter',
//                                             letterSpacing: 0.0,
//                                           ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Row(
//                             mainAxisSize: MainAxisSize.max,
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               Padding(
//                                 padding: EdgeInsetsDirectional.fromSTEB(
//                                     12.0, 8.0, 12.0, 8.0),
//                                 child: Container(
//                                   width: 280.0,
//                                   decoration: BoxDecoration(
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     borderRadius: BorderRadius.circular(12.0),
//                                   ),
//                                   child: Padding(
//                                     padding: EdgeInsets.all(8.0),
//                                     child: Text(
//                                       '약 3개월 정도 예상됩니다',
//                                       style: FlutterFlowTheme.of(context)
//                                           .bodyMedium
//                                           .override(
//                                             fontFamily: 'Inter',
//                                             color: FlutterFlowTheme.of(context)
//                                                 .info,
//                                             letterSpacing: 0.0,
//                                           ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Row(
//                             mainAxisSize: MainAxisSize.max,
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Padding(
//                                 padding: EdgeInsetsDirectional.fromSTEB(
//                                     12.0, 8.0, 12.0, 8.0),
//                                 child: Container(
//                                   width: 280.0,
//                                   decoration: BoxDecoration(
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryBackground,
//                                     borderRadius: BorderRadius.circular(12.0),
//                                   ),
//                                   child: Padding(
//                                     padding: EdgeInsets.all(8.0),
//                                     child: Text(
//                                       '프로젝트의 규모는 어느 정도인가요?',
//                                       style: FlutterFlowTheme.of(context)
//                                           .bodyMedium
//                                           .override(
//                                             fontFamily: 'Inter',
//                                             letterSpacing: 0.0,
//                                           ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ].divide(SizedBox(height: 12.0)),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//                 child: Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).primaryBackground,
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(12.0),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Expanded(
//                           child: TextFormField(
//                             controller: _model.textController,
//                             focusNode: _model.textFieldFocusNode,
//                             autofocus: false,
//                             textInputAction: TextInputAction.send,
//                             obscureText: false,
//                             decoration: InputDecoration(
//                               hintText: '메시지를 입력하세요...',
//                               hintStyle: FlutterFlowTheme.of(context)
//                                   .bodyLarge
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     letterSpacing: 0.0,
//                                   ),
//                               enabledBorder: InputBorder.none,
//                               focusedBorder: InputBorder.none,
//                               errorBorder: InputBorder.none,
//                               focusedErrorBorder: InputBorder.none,
//                               filled: true,
//                               fillColor: FlutterFlowTheme.of(context)
//                                   .secondaryBackground,
//                               suffixIcon: Icon(
//                                 Icons.send,
//                               ),
//                             ),
//                             style: FlutterFlowTheme.of(context)
//                                 .bodyMedium
//                                 .override(
//                                   fontFamily: 'Inter',
//                                   letterSpacing: 0.0,
//                                 ),
//                             validator: _model.textControllerValidator
//                                 .asValidator(context),
//                           ),
//                         ),
//                       ].divide(SizedBox(width: 12.0)),
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.max,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     FFButtonWidget(
//                       onPressed: () {
//                         print('Button pressed ...');
//                       },
//                       text: '이전 대화 보기',
//                       icon: Icon(
//                         Icons.history,
//                         color: FlutterFlowTheme.of(context).secondaryText,
//                         size: 15.0,
//                       ),
//                       options: FFButtonOptions(
//                         width: 120.0,
//                         height: 36.0,
//                         padding: EdgeInsets.all(8.0),
//                         iconPadding:
//                             EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
//                         color: FlutterFlowTheme.of(context).secondaryBackground,
//                         textStyle:
//                             FlutterFlowTheme.of(context).labelMedium.override(
//                                   fontFamily: 'Inter',
//                                   letterSpacing: 0.0,
//                                 ),
//                         elevation: 0.0,
//                         borderSide: BorderSide(
//                           color: FlutterFlowTheme.of(context).alternate,
//                           width: 1.0,
//                         ),
//                         borderRadius: BorderRadius.circular(18.0),
//                       ),
//                     ),
//                     FFButtonWidget(
//                       onPressed: () {
//                         print('Button pressed ...');
//                       },
//                       text: '상세 모드로 전환',
//                       icon: Icon(
//                         Icons.tune,
//                         color: FlutterFlowTheme.of(context).secondaryText,
//                         size: 15.0,
//                       ),
//                       options: FFButtonOptions(
//                         width: 120.0,
//                         height: 36.0,
//                         padding: EdgeInsets.all(8.0),
//                         iconPadding:
//                             EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
//                         color: FlutterFlowTheme.of(context).secondaryBackground,
//                         textStyle:
//                             FlutterFlowTheme.of(context).labelMedium.override(
//                                   fontFamily: 'Inter',
//                                   letterSpacing: 0.0,
//                                 ),
//                         elevation: 0.0,
//                         borderSide: BorderSide(
//                           color: FlutterFlowTheme.of(context).alternate,
//                           width: 1.0,
//                         ),
//                         borderRadius: BorderRadius.circular(18.0),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ].divide(SizedBox(height: 16.0)),
//           ),
//         ),
//       ),
//     );
//   }
// }
