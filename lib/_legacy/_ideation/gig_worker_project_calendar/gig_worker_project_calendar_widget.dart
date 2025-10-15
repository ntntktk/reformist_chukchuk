// import '/flutter_flow/flutter_flow_icon_button.dart';
// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:provider/provider.dart';
import 'gig_worker_project_calendar_model.dart';
import 'package:table_calendar/table_calendar.dart';
export 'gig_worker_project_calendar_model.dart';

// UI 빌드 구조를 분리하여 buildBody 함수로 나눔

class GigWorkerProjectCalendarWidget extends StatefulWidget {
  const GigWorkerProjectCalendarWidget({super.key});

  @override
  State<GigWorkerProjectCalendarWidget> createState() =>
      _GigWorkerProjectCalendarWidgetState();
}

class _GigWorkerProjectCalendarWidgetState
    extends State<GigWorkerProjectCalendarWidget> {
  late GigWorkerProjectCalendarModel _model;

  // 캘린더 상태 관리
  Map<DateTime, List<dynamic>> _events = {};
  // Map<DateTime, List<String>> _events = {};
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GigWorkerProjectCalendarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));

    // 예제 이벤트 데이터 설정
    _events = {
      DateTime.utc(2025, 1, 15): [
        {
          "title": "UI 디자인 프로젝트",
          "platform": "assets/images/kmong_logo.png",
          "type": "project"
        },
        {"title": "이사", "platform": "", "type": "personal"},
      ],
      DateTime.utc(2025, 1, 16): [
        {
          "title": "모바일 앱 디자인",
          "platform": "assets/images/kmong_logo.png",
          "type": "project"
        },
        {"title": "결혼식 축가", "platform": "", "type": "personal"},
      ],
      DateTime.utc(2025, 1, 20): [
        {
          "title": "SEO 최적화",
          "platform": "assets/images/soomgo_logo.png",
          "type": "project"
        },
      ],
    };

    // _events = {
    //   DateTime.utc(2025, 1, 15): [
    //     'UI 디자인 프로젝트',
    //     '웹사이트 개발',
    //     // 'UI Design Project',
    //     // 'Website Development',
    //   ],
    //   DateTime.utc(2025, 1, 16): [
    //     '모바일 앱 디자인',
    //     // 'Mobile App Design',
    //   ],
    //   DateTime.utc(2025, 1, 20): [
    //     'SEO 최적화',
    //     // 'SEO Optimization',
    //   ],
    // };
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: SingleChildScrollView(
        child: buildBody(context),
      ),
    );
  }

  String calculateDDay(DateTime eventDate) {
    final now = DateTime.now();
    final difference = eventDate.difference(now).inDays;

    if (difference == 0) {
      return "D-Day";
    } else if (difference > 0) {
      return "D-${difference}";
    } else {
      return "D+${difference.abs()}";
    }
  }

  Widget buildProjectList(BuildContext context) {
    final events = _getEventsForDay(_selectedDay ?? _focusedDay);
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        final isProject = event["type"] == "project";
        final eventDate = _selectedDay ?? _focusedDay;
        final dDay = calculateDDay(eventDate);

        return Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: FlutterFlowTheme.of(context).primaryBackground,
            ),
            child: Padding(
              padding: EdgeInsets.all(12.0),
              child: Row(
                children: [
                  if (isProject) // 프로젝트일 경우 로고 표시
                    Image.asset(
                      event["platform"]!,
                      width: 32.0,
                      height: 32.0,
                      fit: BoxFit.cover,
                    )
                  else
                    Icon(
                      Icons.event,
                      color: FlutterFlowTheme.of(context).primary,
                      size: 32.0,
                    ),
                  SizedBox(width: 8.0),
                  // 이벤트 제목
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event["title"]!,
                          style: FlutterFlowTheme.of(context).bodyMedium,
                        ),
                        if (!isProject) // 개인 일정일 경우 D-Day 표시
                          Text(
                            dDay,
                            style: FlutterFlowTheme.of(context)
                                .labelSmall
                                .override(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText),
                          ),
                      ],
                    ),
                  ),
                  if (isProject)
                    Icon(
                      Icons.done,
                      color: FlutterFlowTheme.of(context).success,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // 앱바 빌드
  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      automaticallyImplyLeading: false,
      title: Text(
        'Project Calendar',
        style: FlutterFlowTheme.of(context).title1.override(
              fontFamily: 'Inter Tight',
              color: FlutterFlowTheme.of(context).primaryText,
            ),
      ),
      actions: [
        FlutterFlowIconButton(
          borderRadius: 8.0,
          buttonSize: 40.0,
          icon: Icon(
            Icons.close,
            color: FlutterFlowTheme.of(context).primaryText,
            size: 24.0,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        )
      ],
      centerTitle: false,
      elevation: 0.0,
    );
  }

  // 바디 빌드
  Widget buildBody(BuildContext context) {
    return Container(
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
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildHeader(context),
            buildTableCalendar(context),
            buildAvailabilitySlider(context),
            buildProjectList(context),
            // Expanded(child: buildProjectList(context)),
            buildMonthlyEarnings(context),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }

  List<Map<String, String>> _getEventsForDay(DateTime day) {
    return _events[day]?.cast<Map<String, String>>() ?? [];
  }

  // List<String> _getEventsForDay(DateTime day) {
  //   return _events[day] ?? [];
  // }

  // 테이블 캘린더 빌드
  Widget buildTableCalendar(BuildContext context) {
    return TableCalendar(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      eventLoader: _getEventsForDay,
      calendarFormat: CalendarFormat.twoWeeks,
      startingDayOfWeek: StartingDayOfWeek.monday,
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: FlutterFlowTheme.of(context).headlineSmall,
      ),
      calendarStyle: CalendarStyle(
        todayDecoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primary,
          shape: BoxShape.circle,
        ),
        selectedDecoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).info,
          shape: BoxShape.circle,
        ),
        markerDecoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primary,
          shape: BoxShape.circle,
        ),
      ),
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
      },
      onPageChanged: (focusedDay) {
        _focusedDay = focusedDay;
      },
    );
  }

  // 프로젝트 리스트
  // Widget buildProjectList(BuildContext context) {
  //   final events = _getEventsForDay(_selectedDay ?? _focusedDay);
  //   return ListView.builder(
  //     padding: EdgeInsets.zero,
  //     shrinkWrap: true,
  //     physics: NeverScrollableScrollPhysics(),
  //     itemCount: events.length,
  //     itemBuilder: (context, index) {
  //       return Padding(
  //         padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
  //         child: Container(
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(8.0),
  //             color: FlutterFlowTheme.of(context).primaryBackground,
  //           ),
  //           child: Padding(
  //             padding: EdgeInsets.all(12.0),
  //             child: Row(
  //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //               children: [
  //                 Text(
  //                   events[index],
  //                   style: FlutterFlowTheme.of(context).bodyMedium,
  //                 ),
  //                 Icon(
  //                   Icons.done,
  //                   color: FlutterFlowTheme.of(context).success,
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  // 상단 헤더 빌드
  Widget buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'March 2024',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Inter Tight',
                  letterSpacing: 0.0,
                ),
          ),
          Row(
            children: [
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                fillColor: FlutterFlowTheme.of(context).primaryBackground,
                icon: Icon(
                  Icons.filter_list,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                onPressed: () {
                  print('Filter pressed');
                },
              ),
              SizedBox(width: 8.0),
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                fillColor: FlutterFlowTheme.of(context).primaryBackground,
                icon: Icon(
                  Icons.search,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                onPressed: () {
                  print('Search pressed');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 작업 가능 시간 슬라이더
  Widget buildAvailabilitySlider(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Available Hours',
                    style: FlutterFlowTheme.of(context).bodyMedium,
                  ),
                  Text(
                    '6:00 AM - 10:00 PM',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                  ),
                ],
              ),
              Slider(
                activeColor: FlutterFlowTheme.of(context).primary,
                inactiveColor: Color(0x33000000),
                min: 6.0,
                max: 22.0,
                value: _model.sliderValue ??= 10.0,
                onChanged: (newValue) {
                  safeSetState(() => _model.sliderValue = newValue);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 프로젝트 리스트
  // Widget buildProjectList(BuildContext context) {
  //   return ListView.builder(
  //     padding: EdgeInsets.zero,
  //     itemCount: 5, // 예시 데이터 수
  //     itemBuilder: (context, index) {
  //       return Padding(
  //         padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
  //         child: buildProjectCard(context, index),
  //       );
  //     },
  //   );
  // }

  // 프로젝트 카드 빌드
  Widget buildProjectCard(BuildContext context, int index) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('March 15', style: FlutterFlowTheme.of(context).bodyLarge),
              Padding(
                padding: EdgeInsets.all(4.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0x1939D2C0),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      '3 Projects',
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            color: FlutterFlowTheme.of(context).info,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // 기타 프로젝트 상세 구현
        ].divide(SizedBox(height: 8.0)),
      ),
    );
  }

  // 월별 수익 섹션
  Widget buildMonthlyEarnings(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primary,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monthly Earnings',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        color: FlutterFlowTheme.of(context).info,
                      ),
                ),
                Text(
                  '\$2,450',
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        color: FlutterFlowTheme.of(context).info,
                      ),
                ),
              ],
            ),
            Icon(
              Icons.trending_up,
              color: FlutterFlowTheme.of(context).info,
              size: 24.0,
            ),
          ],
        ),
      ),
    );
  }
}

// class GigWorkerProjectCalendarWidget extends StatefulWidget {
//   /// GigWorker Project Calendar캘린더 뷰: 날짜별로 진행 중 및 완료된 프로젝트가 플랫폼 로고와 함께 표시.
//   /// 상세 보기 팝업: 특정 날짜를 클릭하면 프로젝트 리스트와 작업 시간, 수익 표시.
//   /// 투두리스트 섹션: 각 날짜 하단에 투두리스트가 표시되고 완료 여부를 체크 가능.
//   /// 수익 요약: 캘린더 하단에 월별 수익 총합이 표시되어 사용자 수익 관리 지원.
//   /// 가능 시간 설정 UI: 요일과 시간대를 선택할 수 있는 슬라이더 형식 제공.
//   /// 매칭 상태 표시: 가능 시간과 프로젝트 요청이 매칭된 경우 알림 표시.
//   /// 작업 진행률 표시: On-going과 Done 상태를 색상 코드로 구분하여 캘린더에 표시.
//   /// 검색 및 필터 기능: 프로젝트 플랫폼별, 작업 상태별로 캘린더를 필터링 가능.
//   const GigWorkerProjectCalendarWidget({super.key});

//   @override
//   State<GigWorkerProjectCalendarWidget> createState() =>
//       _GigWorkerProjectCalendarWidgetState();
// }

// class _GigWorkerProjectCalendarWidgetState
//     extends State<GigWorkerProjectCalendarWidget> {
//   late GigWorkerProjectCalendarModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => GigWorkerProjectCalendarModel());

//     WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
//         backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
//         automaticallyImplyLeading: false,
//         title: Text(
//           'Project Calendar',
//           style: FlutterFlowTheme.of(context).title1.override(
//                 fontFamily: 'Inter Tight',
//                 color: FlutterFlowTheme.of(context).primaryText,
//               ),
//         ),
//         actions: [
//           FlutterFlowIconButton(
//             borderRadius: 8.0,
//             buttonSize: 40.0,
//             icon: Icon(
//               Icons.close,
//               color: FlutterFlowTheme.of(context).primaryText,
//               size: 24.0,
//             ),
//             onPressed: () {
//               Navigator.pop(context);
//             },
//           )
//         ],
//         centerTitle: false,
//         elevation: 0.0,
//       ),
//       body: Container(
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
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.max,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'March 2024',
//                       style:
//                           FlutterFlowTheme.of(context).headlineMedium.override(
//                                 fontFamily: 'Inter Tight',
//                                 letterSpacing: 0.0,
//                               ),
//                     ),
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         FlutterFlowIconButton(
//                           borderRadius: 8.0,
//                           buttonSize: 40.0,
//                           fillColor:
//                               FlutterFlowTheme.of(context).primaryBackground,
//                           icon: Icon(
//                             Icons.filter_list,
//                             color: FlutterFlowTheme.of(context).primaryText,
//                             size: 24.0,
//                           ),
//                           onPressed: () {
//                             print('IconButton pressed ...');
//                           },
//                         ),
//                         FlutterFlowIconButton(
//                           borderRadius: 8.0,
//                           buttonSize: 40.0,
//                           fillColor:
//                               FlutterFlowTheme.of(context).primaryBackground,
//                           icon: Icon(
//                             Icons.search,
//                             color: FlutterFlowTheme.of(context).primaryText,
//                             size: 24.0,
//                           ),
//                           onPressed: () {
//                             print('IconButton pressed ...');
//                           },
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                   ].divide(SizedBox(width: 12.0)),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).primaryBackground,
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(16.0),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Row(
//                           mainAxisSize: MainAxisSize.max,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Available Hours',
//                               style: FlutterFlowTheme.of(context)
//                                   .bodyMedium
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                             Text(
//                               '6:00 AM - 10:00 PM',
//                               style: FlutterFlowTheme.of(context)
//                                   .bodyMedium
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                           ],
//                         ),
//                         Container(
//                           width: double.infinity,
//                           child: Slider(
//                             activeColor: FlutterFlowTheme.of(context).primary,
//                             inactiveColor: Color(0x33000000),
//                             min: 6.0,
//                             max: 22.0,
//                             value: _model.sliderValue ??= 10.0,
//                             onChanged: (newValue) {
//                               newValue =
//                                   double.parse(newValue.toStringAsFixed(4));
//                               safeSetState(() => _model.sliderValue = newValue);
//                             },
//                           ),
//                         ),
//                       ].divide(SizedBox(height: 12.0)),
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: ListView(
//                   padding: EdgeInsets.zero,
//                   shrinkWrap: true,
//                   scrollDirection: Axis.vertical,
//                   children: [
//                     Padding(
//                       padding:
//                           EdgeInsetsDirectional.fromSTEB(8.0, 8.0, 8.0, 8.0),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8.0),
//                         ),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   8.0, 0.0, 8.0, 0.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     'March 15',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyLarge
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                         4.0, 8.0, 4.0, 8.0),
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         color: Color(0x1939D2C0),
//                                         borderRadius:
//                                             BorderRadius.circular(12.0),
//                                       ),
//                                       child: Padding(
//                                         padding: EdgeInsets.all(8.0),
//                                         child: Text(
//                                           '3 Projects',
//                                           style: FlutterFlowTheme.of(context)
//                                               .labelSmall
//                                               .override(
//                                                 fontFamily: 'Inter',
//                                                 color:
//                                                     FlutterFlowTheme.of(context)
//                                                         .info,
//                                                 letterSpacing: 0.0,
//                                               ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   8.0, 0.0, 8.0, 0.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(16.0),
//                                     child: Image.network(
//                                       'https://images.unsplash.com/photo-1688309770794-32d0ad60aa1d?w=500&h=500',
//                                       width: 32.0,
//                                       height: 32.0,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   Expanded(
//                                     child: Column(
//                                       mainAxisSize: MainAxisSize.max,
//                                       children: [
//                                         Text(
//                                           'UI Design Project',
//                                           style: FlutterFlowTheme.of(context)
//                                               .bodyMedium
//                                               .override(
//                                                 fontFamily: 'Inter',
//                                                 letterSpacing: 0.0,
//                                               ),
//                                         ),
//                                         Row(
//                                           mainAxisSize: MainAxisSize.max,
//                                           children: [
//                                             Icon(
//                                               Icons.schedule,
//                                               color:
//                                                   FlutterFlowTheme.of(context)
//                                                       .secondaryText,
//                                               size: 16.0,
//                                             ),
//                                             Text(
//                                               '2:00 PM - 6:00 PM',
//                                               style:
//                                                   FlutterFlowTheme.of(context)
//                                                       .labelSmall
//                                                       .override(
//                                                         fontFamily: 'Inter',
//                                                         color:
//                                                             FlutterFlowTheme.of(
//                                                                     context)
//                                                                 .secondaryText,
//                                                         letterSpacing: 0.0,
//                                                       ),
//                                             ),
//                                           ].divide(SizedBox(width: 4.0)),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ].divide(SizedBox(width: 12.0)),
//                               ),
//                             ),
//                             Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   8.0, 0.0, 8.0, 0.0),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   gradient: LinearGradient(
//                                     colors: [
//                                       FlutterFlowTheme.of(context).success,
//                                       Color(0x4D249689)
//                                     ],
//                                     stops: [0.5, 1.0],
//                                     begin: AlignmentDirectional(0.0, -1.0),
//                                     end: AlignmentDirectional(0, 1.0),
//                                   ),
//                                   borderRadius: BorderRadius.circular(8.0),
//                                 ),
//                                 child: Padding(
//                                   padding: EdgeInsets.all(12.0),
//                                   child: Row(
//                                     mainAxisSize: MainAxisSize.max,
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text(
//                                         'Completed',
//                                         style: FlutterFlowTheme.of(context)
//                                             .labelMedium
//                                             .override(
//                                               fontFamily: 'Inter',
//                                               color:
//                                                   FlutterFlowTheme.of(context)
//                                                       .info,
//                                               letterSpacing: 0.0,
//                                             ),
//                                       ),
//                                       Text(
//                                         '\$120',
//                                         style: FlutterFlowTheme.of(context)
//                                             .bodyMedium
//                                             .override(
//                                               fontFamily: 'Inter',
//                                               color:
//                                                   FlutterFlowTheme.of(context)
//                                                       .info,
//                                               letterSpacing: 0.0,
//                                             ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ].divide(SizedBox(height: 8.0)),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).primary,
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(12.0),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.max,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Column(
//                           mainAxisSize: MainAxisSize.max,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Monthly Earnings',
//                               style: FlutterFlowTheme.of(context)
//                                   .bodyMedium
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).info,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                             Text(
//                               '\$2,450',
//                               style: FlutterFlowTheme.of(context)
//                                   .headlineSmall
//                                   .override(
//                                     fontFamily: 'Inter Tight',
//                                     color: FlutterFlowTheme.of(context).info,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                           ],
//                         ),
//                         Icon(
//                           Icons.trending_up,
//                           color: FlutterFlowTheme.of(context).info,
//                           size: 24.0,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ].divide(SizedBox(height: 16.0)),
//           ),
//         ),
//       ),
//     );
//   }
// }
