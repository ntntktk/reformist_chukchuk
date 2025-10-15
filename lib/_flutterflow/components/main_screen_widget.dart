import 'package:lms_app/_flutterflow/components/docs_create_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'main_screen_model.dart';
export 'main_screen_model.dart';

import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'main_screen_model.dart';
export 'main_screen_model.dart';

class MainScreenWidget extends StatefulWidget {
  const MainScreenWidget({super.key});

  @override
  State<MainScreenWidget> createState() => _MainScreenWidgetState();
}

class _MainScreenWidgetState extends State<MainScreenWidget> {
  late MainScreenModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MainScreenModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildCustomAppBar(context),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              builder: (context) => DocsCreateWidget());
          // print('FloatingActionButton pressed ...');
        },
        backgroundColor: FlutterFlowTheme.of(context).primary,
        elevation: 8,
        child: Icon(
          Icons.add,
          color: FlutterFlowTheme.of(context).primaryBackground,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                buildTopBanner(context),
                SizedBox(height: 24.0),
                buildQuickSelpingSection(context),
                SizedBox(height: 24.0),
                buildNewRequestsSection(context),
                SizedBox(height: 24.0),
                buildInterestSelperSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget buildCustomAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: FlutterFlowTheme.of(context).primary,
      elevation: 0,
      toolbarHeight: 56.0,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left-side "CELPING" text and toggle button
          Row(
            children: [
              Text(
                'CELPING',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'Inter Tight',
                      color: FlutterFlowTheme.of(context).info,
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(width: 8.0),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF8E79F6),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Text(
                  'OFF',
                  style: FlutterFlowTheme.of(context).bodySmall.override(
                        fontFamily: 'Inter Tight',
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        fontSize: 12.0,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),

          // Right-side notification icon
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: Icon(
                  Icons.notifications_none,
                  color: FlutterFlowTheme.of(context).info,
                  size: 24.0,
                ),
                onPressed: () {
                  print('Notification Icon Pressed');
                },
              ),
              Positioned(
                right: 6.0,
                top: 6.0,
                child: Container(
                  width: 8.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildTopBanner(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primary,
        borderRadius: BorderRadius.circular(16.0),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '오픈이벤트로 받으신 셀피로 첫 셀핑 시작하기',
            style: FlutterFlowTheme.of(context).bodySmall.override(
                  fontFamily: 'Inter Tight',
                  color: FlutterFlowTheme.of(context).secondaryText,
                  fontSize: 12.0,
                ),
          ),
          const SizedBox(height: 8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CELPING REQUEST',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          fontFamily: 'Inter Tight',
                          color: FlutterFlowTheme.of(context).info,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    '전문가 상담, 급한 질문 무엇이든 지금바로\n셀핑으로 해결하세요',
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Inter',
                          color: FlutterFlowTheme.of(context).info,
                          fontSize: 14.0,
                          // height: 1.4,
                        ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  print('Arrow button pressed...');
                },
                child: Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).info,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward,
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              decoration: BoxDecoration(
                color: const Color(0x4CFFFFFF),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Text(
                '1/5',
                style: FlutterFlowTheme.of(context).bodySmall.override(
                      fontFamily: 'Inter',
                      color: FlutterFlowTheme.of(context).info,
                      fontSize: 12.0,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget buildTopBanner(BuildContext context) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: FlutterFlowTheme.of(context).primary,
  //       borderRadius: BorderRadius.circular(16.0),
  //     ),
  //     padding: const EdgeInsets.all(12.0),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               'CELPING REQUEST',
  //               style: FlutterFlowTheme.of(context).headlineMedium.override(
  //                     fontFamily: 'Inter Tight',
  //                     color: FlutterFlowTheme.of(context).info,
  //                   ),
  //             ),
  //             Text(
  //               '전문가 상담, 급한 질문 무엇이든 해결하세요',
  //               style: FlutterFlowTheme.of(context).bodyMedium.override(
  //                     fontFamily: 'Inter',
  //                     color: FlutterFlowTheme.of(context).info,
  //                   ),
  //             ),
  //           ],
  //         ),
  //         FlutterFlowIconButton(
  //           borderRadius: 20.0,
  //           buttonSize: 40.0,
  //           fillColor: const Color(0x33FFFFFF),
  //           icon: Icon(
  //             Icons.notifications_none,
  //             color: FlutterFlowTheme.of(context).info,
  //             size: 24.0,
  //           ),
  //           onPressed: () {
  //             print('IconButton pressed ...');
  //           },
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget buildQuickSelpingSection(BuildContext context) {
    final items = [
      {
        'icon': Icons.map,
        'label': '길안내',
        'color': const Color(0xFFFEDB67),
        'background': const Color(0xFF4B39EF),
      },
      {
        'icon': Icons.touch_app,
        'label': '키오스크',
        'color': const Color(0xFFFF9C67),
        'background': const Color(0xFFE84C4C),
      },
      {
        'icon': Icons.hearing,
        'label': '시·청각보조',
        'color': const Color(0xFF80E2A7),
        'background': const Color(0xFF1A1A1A),
      },
      {
        'icon': Icons.keyboard_control,
        'label': '기타',
        'color': const Color(0xFF84D2F6),
        'background': const Color(0xFF0070F2),
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '퀵셀핑  ',
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          fontFamily: 'Inter Tight',
                          color: FlutterFlowTheme.of(context).info,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  TextSpan(
                    text: '· 빠르게 도움받으세요',
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Inter',
                          color: FlutterFlowTheme.of(context).secondaryText,
                        ),
                  ),
                ],
              ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12.0,
              crossAxisSpacing: 12.0,
              childAspectRatio: 3 / 2,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Container(
                decoration: BoxDecoration(
                  color: item['background'] as Color,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Icon(
                        item['icon'] as IconData,
                        color: item['color'] as Color,
                        size: 32.0,
                      ),
                    ),
                    Positioned(
                      bottom: 16.0,
                      left: 16.0,
                      child: Text(
                        item['label']! as String,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Inter',
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // Widget buildQuickSelpingSection(BuildContext context) {
  //   final items = [
  //     {'icon': Icons.map, 'label': '길안내', 'color': const Color(0x4C4B39EF)},
  //     {
  //       'icon': Icons.touch_app,
  //       'label': '키오스크',
  //       'color': const Color(0x4D39D2C0)
  //     },
  //     {
  //       'icon': Icons.hearing,
  //       'label': '시·청각보조',
  //       'color': const Color(0x4DEE8B60)
  //     },
  //     {
  //       'icon': Icons.keyboard_control,
  //       'label': '기타',
  //       'color': const Color(0x33000000)
  //     },
  //   ];

  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: items
  //         .map(
  //           (item) => Container(
  //             width: 75.0,
  //             height: 75.0,
  //             decoration: BoxDecoration(
  //               color: item['color'] as Color,
  //               borderRadius: BorderRadius.circular(16.0),
  //             ),
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Icon(
  //                   item['icon'] as IconData,
  //                   color: FlutterFlowTheme.of(context).info,
  //                   size: 32.0,
  //                 ),
  //                 const SizedBox(height: 4.0),
  //                 Text(
  //                   item['label']! as String,
  //                   style: FlutterFlowTheme.of(context).bodySmall.override(
  //                         fontFamily: 'Inter',
  //                         color: FlutterFlowTheme.of(context).info,
  //                       ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         )
  //         .toList(),
  //   );
  // }
  Widget buildNewRequestsSection(BuildContext context) {
    final requests = [
      {
        'title': '중학영어 교과서 번역 요청',
        'category': '외국어',
        'time': '1분 전',
        'status': '지원가능',
        'statusColor': const Color(0xFF4B39EF),
      },
      {
        'title': '자동차 정비 잘 아시는 분',
        'category': '기술지원',
        'time': '5분 전',
        'status': '지원가능',
        'statusColor': const Color(0xFFE84C4C),
      },
      {
        'title': '중국어 실시간 통역 요청드려요',
        'category': '외국어',
        'time': '10분 전',
        'status': '지원마감',
        'statusColor': const Color(0xFF808080),
      },
      {
        'title': '길안내',
        'category': '봉사지원',
        'time': '2022-08-15',
        'status': '지원가능',
        'statusColor': const Color(0xFF4B39EF),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '신규 셀핑 요청',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Inter Tight',
                  ),
            ),
            Text(
              '더보기 >',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).primary,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 16.0),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: requests.length,
          itemBuilder: (context, index) {
            final request = requests[index] as Map<String, dynamic>;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).alternate,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          request['title']!,
                          style: FlutterFlowTheme.of(context).bodyMedium,
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          '${request['category']} · ${request['time']}',
                          style: FlutterFlowTheme.of(context)
                              .labelSmall
                              .override(
                                fontFamily: 'Inter',
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                              ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: request['statusColor']!.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Text(
                        request['status']!,
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              fontFamily: 'Inter',
                              color: request['statusColor'],
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16.0),
        ClipRRect(
          borderRadius: BorderRadius.circular(12.0),
          child: Image.asset(
            'assets/images/celping_banner.png', // Update with the correct image path
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  // Widget buildNewRequestsSection(BuildContext context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Text(
  //             '신규 셀핑 요청',
  //             style: FlutterFlowTheme.of(context).titleMedium.override(
  //                   fontFamily: 'Inter Tight',
  //                 ),
  //           ),
  //           Text(
  //             '더보기 >',
  //             style: FlutterFlowTheme.of(context).bodySmall.override(
  //                   fontFamily: 'Inter',
  //                   color: FlutterFlowTheme.of(context).primary,
  //                 ),
  //           ),
  //         ],
  //       ),
  //       const SizedBox(height: 16.0),
  //       Container(
  //         padding: const EdgeInsets.all(12.0),
  //         decoration: BoxDecoration(
  //           color: FlutterFlowTheme.of(context).secondaryBackground,
  //           borderRadius: BorderRadius.circular(12.0),
  //           border: Border.all(
  //             color: FlutterFlowTheme.of(context).alternate,
  //           ),
  //         ),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   '중학영어 교과서 번역 요청',
  //                   style: FlutterFlowTheme.of(context).bodyMedium,
  //                 ),
  //                 Text(
  //                   '외국어 · 1분 전',
  //                   style: FlutterFlowTheme.of(context).labelSmall.override(
  //                         fontFamily: 'Inter',
  //                         color: FlutterFlowTheme.of(context).secondaryText,
  //                       ),
  //                 ),
  //               ],
  //             ),
  //             Container(
  //               padding: const EdgeInsets.all(8.0),
  //               decoration: BoxDecoration(
  //                 color: const Color(0x1A4B39EF),
  //                 borderRadius: BorderRadius.circular(12.0),
  //               ),
  //               child: Text(
  //                 '지원가능',
  //                 style: FlutterFlowTheme.of(context).labelSmall.override(
  //                       fontFamily: 'Inter',
  //                       color: FlutterFlowTheme.of(context).primary,
  //                     ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }
  Widget buildInterestSelperSection(BuildContext context) {
    final selpers = [
      {
        'name': 'ReforMist',
        'categories': '생활영어, PC, 컴팅',
        'description': '안녕하세요, 생활영어에 궁금증이 있다면 언제든지...',
        'image':
            'https://images.unsplash.com/photo-1518333648466-e7e0bb965e70?w=500&h=500',
      },
      {
        'name': '딸기엄마',
        'categories': '요리, 생활지식, 중국어',
        'description': '주부 노하우 대공개, 중국어 통역도 가능합니다.',
        'image':
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500&h=500',
      },
      {
        'name': '현지영어전문가',
        'categories': '봉사, 영어, 영상편집',
        'description': '영상편집 궁금하세요? 셀핑으로 도움을 주고 싶어요.',
        'image':
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=500&h=500',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '관심분야 셀퍼',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Inter Tight',
                  ),
            ),
            Text(
              '더보기 >',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).primary,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 16.0),
        SizedBox(
          height: 150.0,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: selpers.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16.0),
            itemBuilder: (context, index) {
              final selper = selpers[index];
              return Container(
                width: 250.0,
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).alternate,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 48.0,
                      height: 48.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).accent1,
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24.0),
                        child: Image.network(
                          selper['image']!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            selper['name']!,
                            style: FlutterFlowTheme.of(context).bodyMedium,
                          ),
                          const SizedBox(height: 4.0),
                          Text(
                            selper['categories']!,
                            style: FlutterFlowTheme.of(context)
                                .labelSmall
                                .override(
                                  fontFamily: 'Inter',
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                ),
                          ),
                          const SizedBox(height: 4.0),
                          Text(
                            selper['description']!,
                            style:
                                FlutterFlowTheme.of(context).bodySmall.override(
                                      fontFamily: 'Inter',
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                    ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Widget buildInterestSelperSection(BuildContext context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Text(
  //             '관심분야 셀퍼',
  //             style: FlutterFlowTheme.of(context).titleMedium.override(
  //                   fontFamily: 'Inter Tight',
  //                 ),
  //           ),
  //           Text(
  //             '더보기 >',
  //             style: FlutterFlowTheme.of(context).bodySmall.override(
  //                   fontFamily: 'Inter',
  //                   color: FlutterFlowTheme.of(context).primary,
  //                 ),
  //           ),
  //         ],
  //       ),
  //       const SizedBox(height: 16.0),
  //       Container(
  //         height: 120.0,
  //         child: ListView(
  //           scrollDirection: Axis.horizontal,
  //           children: [
  //             Container(
  //               width: 280.0,
  //               padding: const EdgeInsets.all(12.0),
  //               decoration: BoxDecoration(
  //                 color: FlutterFlowTheme.of(context).secondaryBackground,
  //                 borderRadius: BorderRadius.circular(12.0),
  //                 border: Border.all(
  //                   color: FlutterFlowTheme.of(context).alternate,
  //                 ),
  //               ),
  //               child: Row(
  //                 children: [
  //                   Container(
  //                     width: 48.0,
  //                     height: 48.0,
  //                     decoration: BoxDecoration(
  //                       color: FlutterFlowTheme.of(context).accent1,
  //                       borderRadius: BorderRadius.circular(24.0),
  //                     ),
  //                     child: ClipRRect(
  //                       borderRadius: BorderRadius.circular(24.0),
  //                       child: Image.network(
  //                         'https://images.unsplash.com/photo-1518333648466-e7e0bb965e70?w=500&h=500',
  //                         fit: BoxFit.cover,
  //                       ),
  //                     ),
  //                   ),
  //                   const SizedBox(width: 12.0),
  //                   Expanded(
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         Text(
  //                           'ReforMist',
  //                           style: FlutterFlowTheme.of(context).bodyMedium,
  //                         ),
  //                         Text(
  //                           '생활영어, PC, 컴팅',
  //                           style: FlutterFlowTheme.of(context)
  //                               .labelSmall
  //                               .override(
  //                                 fontFamily: 'Inter',
  //                                 color: FlutterFlowTheme.of(context)
  //                                     .secondaryText,
  //                               ),
  //                         ),
  //                         Text(
  //                           '안녕하세요, 생활영어에 궁금증이 있다면 언제든지...',
  //                           style:
  //                               FlutterFlowTheme.of(context).bodySmall.override(
  //                                     fontFamily: 'Inter',
  //                                     color: FlutterFlowTheme.of(context)
  //                                         .secondaryText,
  //                                   ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }
}

// class MainScreenWidget extends StatefulWidget {
//   /// ### 1. **첫 번째 구간: 상단 영역 (배너와 퀵셀핑)**
//   ///
//   /// 1. **배너**는 화면 상단에 위치하며 "CELPING REQUEST"라는 주요 문구와 함께 사용자들에게 서비스를 소개합니다.
//   /// 2. "전문가 상담, 급한 질문 무엇이든 해결하세요"라는 서브텍스트가 있어 서비스를 홍보합니다.
//   /// 3. 화면 오른쪽 상단에는 알림 아이콘이 있으며, 사용자의 새로운 알림 확인을 돕습니다.
//   /// 4. **퀵셀핑 영역**에는 네 가지 주요 버튼이 배치되어 있습니다.
//   /// 5. "길안내", "키오스크", "시·청각보조", "기타"와 같은 선택지가 있어 빠른 요청이 가능합니다.
//   /// 6. 버튼은 직관적인 아이콘과 각기 다른 배경색으로 구분되어 있습니다.
//   /// 7. 버튼 클릭 시, 사용자가 요청할 수 있는 관련 서비스로 바로 연결됩니다.
//   /// 8. 전체적으로 사용자가 서비스의 핵심 기능을 빠르게 접근할 수 있도록 설계되었습니다.
//   ///
//   /// ---
//   ///
//   /// ### 2. **두 번째 구간: 신규 셀핑 요청 목록**
//   ///
//   /// 1. 이 섹션은 사용자가 최신 요청 사항을 확인할 수 있도록 목록 형태로 제공합니다.
//   /// 2. 각 요청에는 제목, 카테고리, 요청 시간 등이 표시됩니다.
//   /// 3. 예: "중학영어 교과서 번역 요청 (외국어 · 1분 전)"과 같은 형태입니다.
//   /// 4. 요청의 지원 가능 여부는 "지원가능" 또는 "지원마감"으로 나타납니다.
//   /// 5. 요청의 카테고리는 색상으로 구분되어 시각적 명확성을 더합니다.
//   /// 6. "더보기" 버튼을 눌러 더 많은 요청을 확인할 수 있습니다.
//   /// 7. 사용자는 이 섹션에서 필요한 요청을 빠르게 찾아 지원할 수 있습니다.
//   /// 8. 사용자 간의 실시간 연결을 돕는 핵심 기능을 직관적으로 제공합니다.
//   ///
//   /// ---
//   ///
//   /// ### 3. **세 번째 구간: 관심분야 셀퍼**
//   ///
//   /// 1. 사용자가 설정한 관심분야에 맞는 셀퍼 추천 목록이 표시됩니다.
//   /// 2. 각 셀퍼 카드에는 이름, 분야, 간단한 소개가 포함됩니다.
//   /// 3. 예: "ReforMist - 생활영어, PC, 컴팅. 안녕하세요, 생활영어에 궁금증이 있다면 언제든지..."와 같은 형태입니다.
//   /// 4. 셀퍼의 프로필 이미지(아이콘)와 주요 카테고리가 함께 표시되어 쉽게 이해할 수 있습니다.
//   /// 5. 스크롤 가능한 가로 리스트로 구성되어, 여러 명의 셀퍼를 확인할 수 있습니다.
//   /// 6. "더보기" 버튼을 통해 추가적인 셀퍼 추천 목록으로 이동할 수 있습니다.
//   /// 7. 관심분야에 맞춘 개인화된 추천 기능을 통해 사용자와 셀퍼 간 연결을 강화합니다.
//   /// 8. 시각적 구성과 정보 배치는 간결하고 명확하게 정리되었습니다.
//   ///
//   /// 필요한 수정 사항이 있으면 알려주세요! 😊
//   const MainScreenWidget({super.key});

//   @override
//   State<MainScreenWidget> createState() => _MainScreenWidgetState();
// }

// class _MainScreenWidgetState extends State<MainScreenWidget> {
//   late MainScreenModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => MainScreenModel());
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).secondaryBackground,
//         ),
//         child: Padding(
//           padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).primary,
//                     borderRadius: BorderRadius.circular(16.0),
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
//                               'CELPING REQUEST',
//                               style: FlutterFlowTheme.of(context)
//                                   .headlineMedium
//                                   .override(
//                                     fontFamily: 'Inter Tight',
//                                     color: FlutterFlowTheme.of(context).info,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                             Text(
//                               '전문가 상담, 급한 질문 무엇이든 해결하세요',
//                               style: FlutterFlowTheme.of(context)
//                                   .bodyMedium
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).info,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                           ].divide(SizedBox(height: 8.0)),
//                         ),
//                         FlutterFlowIconButton(
//                           borderRadius: 20.0,
//                           buttonSize: 40.0,
//                           fillColor: Color(0x33FFFFFF),
//                           icon: Icon(
//                             Icons.notifications_none,
//                             color: FlutterFlowTheme.of(context).info,
//                             size: 24.0,
//                           ),
//                           onPressed: () {
//                             print('IconButton pressed ...');
//                           },
//                         ),
//                       ].divide(SizedBox(width: 16.0)),
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Container(
//                   width: double.infinity,
//                   child: Column(
//                     mainAxisSize: MainAxisSize.max,
//                     children: [
//                       Row(
//                         mainAxisSize: MainAxisSize.max,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             width: 75.0,
//                             height: 75.0,
//                             decoration: BoxDecoration(
//                               color: Color(0x4C4B39EF),
//                               borderRadius: BorderRadius.circular(16.0),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   8.0, 8.0, 8.0, 8.0),
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.map,
//                                     color: FlutterFlowTheme.of(context).info,
//                                     size: 32.0,
//                                   ),
//                                   Text(
//                                     '길안내',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodySmall
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color:
//                                               FlutterFlowTheme.of(context).info,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                 ].divide(SizedBox(height: 4.0)),
//                               ),
//                             ),
//                           ),
//                           Container(
//                             width: 75.0,
//                             height: 75.0,
//                             decoration: BoxDecoration(
//                               color: Color(0x4D39D2C0),
//                               borderRadius: BorderRadius.circular(16.0),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   8.0, 8.0, 8.0, 8.0),
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.touch_app,
//                                     color: FlutterFlowTheme.of(context).info,
//                                     size: 32.0,
//                                   ),
//                                   Text(
//                                     '키오스크',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodySmall
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color:
//                                               FlutterFlowTheme.of(context).info,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                 ].divide(SizedBox(height: 4.0)),
//                               ),
//                             ),
//                           ),
//                           Container(
//                             width: 75.0,
//                             height: 75.0,
//                             decoration: BoxDecoration(
//                               color: Color(0x4DEE8B60),
//                               borderRadius: BorderRadius.circular(16.0),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   8.0, 8.0, 8.0, 8.0),
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.hearing,
//                                     color: FlutterFlowTheme.of(context).info,
//                                     size: 32.0,
//                                   ),
//                                   Text(
//                                     '시·청각보조',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodySmall
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color:
//                                               FlutterFlowTheme.of(context).info,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                 ].divide(SizedBox(height: 4.0)),
//                               ),
//                             ),
//                           ),
//                           Container(
//                             width: 75.0,
//                             height: 75.0,
//                             decoration: BoxDecoration(
//                               color: Color(0x33000000),
//                               borderRadius: BorderRadius.circular(16.0),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   8.0, 8.0, 8.0, 8.0),
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.keyboard_control,
//                                     color: FlutterFlowTheme.of(context)
//                                         .primaryText,
//                                     size: 32.0,
//                                   ),
//                                   Text(
//                                     '기타',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodySmall
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .primaryText,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                 ].divide(SizedBox(height: 4.0)),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ].divide(SizedBox(height: 16.0)),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.max,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           '신규 셀핑 요청',
//                           style:
//                               FlutterFlowTheme.of(context).titleMedium.override(
//                                     fontFamily: 'Inter Tight',
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '더보기 >',
//                           style:
//                               FlutterFlowTheme.of(context).bodySmall.override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                       ],
//                     ),
//                     Column(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Padding(
//                           padding: EdgeInsetsDirectional.fromSTEB(
//                               12.0, 0.0, 12.0, 0.0),
//                           child: Container(
//                             width: double.infinity,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context)
//                                   .secondaryBackground,
//                               borderRadius: BorderRadius.circular(12.0),
//                               border: Border.all(
//                                 color: FlutterFlowTheme.of(context).alternate,
//                                 width: 1.0,
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsets.all(12.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Column(
//                                     mainAxisSize: MainAxisSize.max,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         '중학영어 교과서 번역 요청',
//                                         style: FlutterFlowTheme.of(context)
//                                             .bodyMedium
//                                             .override(
//                                               fontFamily: 'Inter',
//                                               letterSpacing: 0.0,
//                                             ),
//                                       ),
//                                       Text(
//                                         '외국어 · 1분 전',
//                                         style: FlutterFlowTheme.of(context)
//                                             .labelSmall
//                                             .override(
//                                               fontFamily: 'Inter',
//                                               color:
//                                                   FlutterFlowTheme.of(context)
//                                                       .secondaryText,
//                                               letterSpacing: 0.0,
//                                             ),
//                                       ),
//                                     ].divide(SizedBox(height: 4.0)),
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                         4.0, 8.0, 4.0, 8.0),
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         color: Color(0x1A4B39EF),
//                                         borderRadius:
//                                             BorderRadius.circular(12.0),
//                                       ),
//                                       child: Padding(
//                                         padding: EdgeInsets.all(8.0),
//                                         child: Text(
//                                           '지원가능',
//                                           style: FlutterFlowTheme.of(context)
//                                               .labelSmall
//                                               .override(
//                                                 fontFamily: 'Inter',
//                                                 color:
//                                                     FlutterFlowTheme.of(context)
//                                                         .primary,
//                                                 letterSpacing: 0.0,
//                                               ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ].divide(SizedBox(height: 12.0)),
//                     ),
//                   ].divide(SizedBox(height: 16.0)),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.max,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           '관심분야 셀퍼',
//                           style:
//                               FlutterFlowTheme.of(context).titleMedium.override(
//                                     fontFamily: 'Inter Tight',
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '더보기 >',
//                           style:
//                               FlutterFlowTheme.of(context).bodySmall.override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                       ],
//                     ),
//                     Container(
//                       height: 120.0,
//                       child: ListView(
//                         padding: EdgeInsets.zero,
//                         scrollDirection: Axis.horizontal,
//                         children: [
//                           Container(
//                             width: 280.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context)
//                                   .secondaryBackground,
//                               borderRadius: BorderRadius.circular(12.0),
//                               border: Border.all(
//                                 color: FlutterFlowTheme.of(context).alternate,
//                                 width: 1.0,
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   12.0, 12.0, 12.0, 12.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 children: [
//                                   Container(
//                                     width: 48.0,
//                                     height: 48.0,
//                                     decoration: BoxDecoration(
//                                       color:
//                                           FlutterFlowTheme.of(context).accent1,
//                                       borderRadius: BorderRadius.circular(24.0),
//                                     ),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(24.0),
//                                       child: Image.network(
//                                         'https://images.unsplash.com/photo-1518333648466-e7e0bb965e70?w=500&h=500',
//                                         width: 48.0,
//                                         height: 48.0,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                   Expanded(
//                                     child: Column(
//                                       mainAxisSize: MainAxisSize.max,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           'ReforMist',
//                                           style: FlutterFlowTheme.of(context)
//                                               .bodyMedium
//                                               .override(
//                                                 fontFamily: 'Inter',
//                                                 letterSpacing: 0.0,
//                                               ),
//                                         ),
//                                         Text(
//                                           '생활영어, PC, 컴팅',
//                                           style: FlutterFlowTheme.of(context)
//                                               .labelSmall
//                                               .override(
//                                                 fontFamily: 'Inter',
//                                                 color:
//                                                     FlutterFlowTheme.of(context)
//                                                         .secondaryText,
//                                                 letterSpacing: 0.0,
//                                               ),
//                                         ),
//                                         Text(
//                                           '안녕하세요, 생활영어에 궁금증이 있다면 언제든지...',
//                                           style: FlutterFlowTheme.of(context)
//                                               .bodySmall
//                                               .override(
//                                                 fontFamily: 'Inter',
//                                                 color:
//                                                     FlutterFlowTheme.of(context)
//                                                         .secondaryText,
//                                                 letterSpacing: 0.0,
//                                               ),
//                                         ),
//                                       ].divide(SizedBox(height: 4.0)),
//                                     ),
//                                   ),
//                                 ].divide(SizedBox(width: 12.0)),
//                               ),
//                             ),
//                           ),
//                         ].divide(SizedBox(width: 16.0)),
//                       ),
//                     ),
//                   ].divide(SizedBox(height: 16.0)),
//                 ),
//               ),
//             ].divide(SizedBox(height: 24.0)),
//           ),
//         ),
//       ),
//     );
//   }
// }
