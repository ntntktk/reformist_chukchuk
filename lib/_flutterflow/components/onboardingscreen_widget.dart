import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:lms_app/_flutterflow/components/loginscreen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';

import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'onboardingscreen_model.dart';
import 'package:carousel_slider/carousel_slider.dart';
export 'onboardingscreen_model.dart';

class OnboardingscreenWidget extends StatefulWidget {
  /// 이 온보딩 페이지는 다음과 같이 묘사할 수 있습니다:
  ///
  /// 1. **상단 영역**: "WELCOME"과 "실시간 지식나눔, 셀핑" 텍스트로 앱의 핵심 가치를 전달.
  /// 2. **닫기 버튼**: 우측 상단의 `×` 버튼으로 온보딩 화면을 종료 가능.
  /// 3. **중앙 콘텐츠**: 앱 화면 미리보기 이미지와 "CELPING REQUEST"를 포함, 주요 기능 설명 제공.
  /// 4. **설명 텍스트**: "전문가 상담, 급한 질문..."으로 기능에 대한 간단한 안내 제공.
  /// 5. **슬라이드 인디케이터**: 현재 온보딩 페이지 위치를 점으로 표시.
  /// 6. **가입 버튼**: "가입하고 혜택받기" 강조, 둥근 흰색 버튼으로 주요 액션 유도.
  /// 7. **로그인 링크**: "이미 회원이신가요? 로그인" 링크 제공, 노란색으로 강조.
  /// 8. **컬러 스킴**: 보라색 배경과 흰색/노란색 텍스트로 시각적 대비를 통해 정보 강조.
  const OnboardingscreenWidget({super.key});

  @override
  State<OnboardingscreenWidget> createState() => _OnboardingscreenWidgetState();
}

class _OnboardingscreenWidgetState extends State<OnboardingscreenWidget> {
  late OnboardingscreenModel _model;
  int currentSlideIndex = 0;

  final List<Map<String, String>> slides = [
    {
      "title": "WELCOME",
      "subtitle": "실시간 지식나눔, 셀핑",
      "image": "assets/images/Mobile.png",
      "description": "전문가 상담, 급한 질문이 있다면\n셀핑에서 바로 해결하세요"
    },
    {
      "title": "CELPING CONNECT",
      "subtitle": "행복해지는 지식마켓!",
      "image": "assets/images/Mobile-1.png",
      "description": "새로운 경험과 유익한 도움을 주고받으세요."
    },
    {
      "title": "PROFILE PAGE",
      "subtitle": "내일 더 빛나는 프로필",
      "image": "assets/images/Mobile.png",
      "description": "활동 내역과 평점을 확인하고 개선하세요."
    },
    {
      "title": "POWERFUL SERVICE",
      "subtitle": "비디오, 채팅, 음성 상담 가능!",
      "image": "assets/images/Mobile-1.png",
      "description": "사용자 맞춤형 경험을 제공합니다."
    },
    {
      "title": "ENJOY CELPING LIFE",
      "subtitle": "셀핑 후 수익도 한눈에 확인~",
      "image": "assets/images/Mobile.png",
      "description": "간단하고 투명한 수익 관리 시스템."
    },
  ];

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardingscreenModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: buildCarouselSlider(context),
        ),
        buildIndicator(context),
        buildActionButtons(context),
        SizedBox(
          height: 16.0,
        )
      ],
    );
  }

  // Widget buildBody(BuildContext context) {
  //   return PageView(
  //     children: [
  //       buildOnboardingSlide(
  //         context,
  //         title: 'WELCOME',
  //         subtitle: '실시간 지식나눔, 셀핑',
  //         imageUrl:
  //             'https://via.placeholder.com/300x600', // Replace with actual URL
  //         headline: 'CELPING REQUEST',
  //         description: '전문가 상담, 급한 질문이 있다면\n셀핑에서 바로 해결하세요',
  //       ),
  //       buildOnboardingSlide(
  //         context,
  //         title: 'CELPING CONNECT',
  //         subtitle: '행복해지는 연결의 플랫폼',
  //         imageUrl:
  //             'https://via.placeholder.com/300x600', // Replace with actual URL
  //         headline: 'SHARE YOUR SKILLS',
  //         description: '지식과 경험을 공유하고, 함께 성장하세요',
  //       ),
  //       buildOnboardingSlide(
  //         context,
  //         title: 'CREATE PROFILE',
  //         subtitle: '나를 표현할 수 있는 프로필',
  //         imageUrl:
  //             'https://via.placeholder.com/300x600', // Replace with actual URL
  //         headline: 'BUILD YOUR PRESENCE',
  //         description: '활동 이력을 쌓고 나를 증명하세요',
  //       ),
  //       buildOnboardingSlide(
  //         context,
  //         title: 'POWERFUL SERVICE',
  //         subtitle: '비디오, 채팅, 음성상담 가능!',
  //         imageUrl:
  //             'https://via.placeholder.com/300x600', // Replace with actual URL
  //         headline: 'ANYWHERE, ANYTIME',
  //         description: '다양한 상담 방식으로 원하는 도움을 받으세요',
  //       ),
  //       buildOnboardingSlide(
  //         context,
  //         title: 'ENJOY CELPING LIFE',
  //         subtitle: '활동 후 수익은 현금으로 입출금~',
  //         imageUrl:
  //             'https://via.placeholder.com/300x600', // Replace with actual URL
  //         headline: 'GET REWARDED',
  //         description: '활동 후 적립된 포인트를 현금화하세요',
  //       ),
  //     ],
  //   );
  // }

  Widget buildCarouselSlider(BuildContext context) {
    return CarouselSlider(
      items: slides.map((slide) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                slide['title'] ?? '',
                style: const TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  // Colors.black54,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                slide['subtitle'] ?? '',
                style: const TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  // Colors.black87,
                ),
              ),
              const SizedBox(height: 24.0),
              Image.asset(
                slide['image'] ?? '',
                width: 250,
                height: 400,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16.0),
              Text(
                slide['description'] ?? '',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16.0,
                  color: Colors.white,
                  // Colors.black87,
                ),
              ),
            ],
          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: MediaQuery.of(context).size.height * 0.75,
        viewportFraction: 1.0,
        enableInfiniteScroll: false,
        onPageChanged: (index, reason) {
          setState(() {
            currentSlideIndex = index;
          });
        },
      ),
    );
  }

  Widget buildIndicator(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(slides.length, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            width: currentSlideIndex == index ? 12.0 : 8.0,
            height: 8.0,
            decoration: BoxDecoration(
              color: currentSlideIndex == index
                  ? Colors.purple
                  : Colors.purple.shade200,
              borderRadius: BorderRadius.circular(4.0),
            ),
          );
        }),
      ),
    );
  }

  Widget buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.0),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16.0),
            ),
            onPressed: () {
              NextScreen.iOS(context, LoginscreenWidget());
              // print('가입 버튼 클릭');
            },
            child: const Text(
              '가입하고 혜택받기',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8.0),
          RichText(
            text: TextSpan(
              text: '이미 회원이신가요? ',
              style: const TextStyle(
                fontSize: 14.0,
                color: Colors.black54,
              ),
              children: [
                TextSpan(
                  text: '로그인',
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: Colors.yellow,
                    fontWeight: FontWeight.bold,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      print('로그인 클릭');
                    },
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget buildOnboardingSlide(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String imageUrl,
    required String headline,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Top Section with Title and Close Button
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style:
                            FlutterFlowTheme.of(context).headlineSmall.override(
                                  fontFamily: 'Inter Tight',
                                  color: FlutterFlowTheme.of(context).info,
                                ),
                      ),
                      Text(
                        subtitle,
                        style: FlutterFlowTheme.of(context).titleLarge.override(
                              fontFamily: 'Inter Tight',
                              color: FlutterFlowTheme.of(context).info,
                            ),
                      ),
                    ],
                  ),
                  FlutterFlowIconButton(
                    icon: Icon(Icons.close, size: 24.0),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Image.asset(
                'assets/images/Mobile.png',
                width: double.infinity,
                height: 300.0,
                fit: BoxFit.contain,
              ),
              // network(
              //   imageUrl,
              //   width: double.infinity,
              //   height: 300.0,
              //   fit: BoxFit.contain,
              // ),
              const SizedBox(height: 16.0),
            ],
          ),

          // Middle Section with Headline and Description
          Column(
            children: [
              Text(
                headline,
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'Inter Tight',
                      color: FlutterFlowTheme.of(context).info,
                    ),
              ),
              const SizedBox(height: 8.0),
              Text(
                description,
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Inter',
                      color: FlutterFlowTheme.of(context).info,
                    ),
              ),
            ],
          ),

          // Bottom Section with Dots and Buttons
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8.0,
                    height: 8.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).info,
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Container(
                    width: 8.0,
                    height: 8.0,
                    decoration: BoxDecoration(
                      color: Color(0x4DFFFFFF),
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Container(
                    width: 8.0,
                    height: 8.0,
                    decoration: BoxDecoration(
                      color: Color(0x4DFFFFFF),
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              FFButtonWidget(
                text: '가입하고 혜택받기',
                onPressed: () {
                  NextScreen.iOS(context, LoginscreenWidget());
                },
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 50.0,
                  color: FlutterFlowTheme.of(context).info,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                        fontFamily: 'Inter Tight',
                        color: FlutterFlowTheme.of(context).primary,
                      ),
                  borderRadius: BorderRadius.circular(25.0),
                ),
              ),
              const SizedBox(height: 8.0),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '이미 회원이신가요? ',
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily: 'Inter',
                            color: FlutterFlowTheme.of(context).info,
                          ),
                    ),
                    TextSpan(
                      text: '로그인',
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily: 'Inter',
                            color: const Color(0xFFFFF9C4),
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          body: buildBody(context),
          // Padding(
          //   padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
          //   child: Container(
          //     width: double.infinity,
          //     decoration: BoxDecoration(
          //       color: FlutterFlowTheme.of(context).primary,
          //       borderRadius: BorderRadius.circular(0.0),
          //     ),
          //     child: Padding(
          //       padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
          //       child: Column(
          //         mainAxisSize: MainAxisSize.min,
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           Column(
          //             mainAxisSize: MainAxisSize.min,
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               Row(
          //                 mainAxisSize: MainAxisSize.max,
          //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                 children: [
          //                   Column(
          //                     mainAxisSize: MainAxisSize.max,
          //                     crossAxisAlignment: CrossAxisAlignment.start,
          //                     children: [
          //                       Text(
          //                         'WELCOME',
          //                         style: FlutterFlowTheme.of(context)
          //                             .headlineSmall
          //                             .override(
          //                               fontFamily: 'Inter Tight',
          //                               color: FlutterFlowTheme.of(context).info,
          //                               letterSpacing: 0.0,
          //                             ),
          //                       ),
          //                       Text(
          //                         '실시간 지식나눔, 셀핑',
          //                         style: FlutterFlowTheme.of(context)
          //                             .titleLarge
          //                             .override(
          //                               fontFamily: 'Inter Tight',
          //                               color: FlutterFlowTheme.of(context).info,
          //                               letterSpacing: 0.0,
          //                             ),
          //                       ),
          //                     ],
          //                   ),
          //                   FlutterFlowIconButton(
          //                     borderColor: Colors.transparent,
          //                     buttonSize: 40.0,
          //                     icon: Icon(
          //                       Icons.close,
          //                       color: FlutterFlowTheme.of(context).info,
          //                       size: 24.0,
          //                     ),
          //                     onPressed: () {
          //                       print('IconButton pressed ...');
          //                     },
          //                   ),
          //                 ],
          //               ),
          //               Image.network(
          //                 'https://images.unsplash.com/photo-1599202875854-23b7cd490ff4?w=800&h=800',
          //                 width: double.infinity,
          //                 height: 300.0,
          //                 fit: BoxFit.contain,
          //               ),
          //               Column(
          //                 mainAxisSize: MainAxisSize.min,
          //                 crossAxisAlignment: CrossAxisAlignment.center,
          //                 children: [
          //                   Text(
          //                     'CELPING REQUEST',
          //                     textAlign: TextAlign.center,
          //                     style: FlutterFlowTheme.of(context)
          //                         .headlineMedium
          //                         .override(
          //                           fontFamily: 'Inter Tight',
          //                           color: FlutterFlowTheme.of(context).info,
          //                           letterSpacing: 0.0,
          //                         ),
          //                   ),
          //                   Text(
          //                     '전문가 상담, 급한 질문이 있다면\n셀핑에서 바로 해결하세요',
          //                     textAlign: TextAlign.center,
          //                     style:
          //                         FlutterFlowTheme.of(context).bodyLarge.override(
          //                               fontFamily: 'Inter',
          //                               color: FlutterFlowTheme.of(context).info,
          //                               letterSpacing: 0.0,
          //                             ),
          //                   ),
          //                 ].divide(SizedBox(height: 8.0)),
          //               ),
          //               Row(
          //                 mainAxisSize: MainAxisSize.max,
          //                 mainAxisAlignment: MainAxisAlignment.center,
          //                 children: [
          //                   Container(
          //                     width: 8.0,
          //                     height: 8.0,
          //                     decoration: BoxDecoration(
          //                       color: FlutterFlowTheme.of(context).info,
          //                       borderRadius: BorderRadius.circular(4.0),
          //                     ),
          //                   ),
          //                   Container(
          //                     width: 8.0,
          //                     height: 8.0,
          //                     decoration: BoxDecoration(
          //                       color: Color(0x4DFFFFFF),
          //                       borderRadius: BorderRadius.circular(4.0),
          //                     ),
          //                   ),
          //                   Container(
          //                     width: 8.0,
          //                     height: 8.0,
          //                     decoration: BoxDecoration(
          //                       color: Color(0x4DFFFFFF),
          //                       borderRadius: BorderRadius.circular(4.0),
          //                     ),
          //                   ),
          //                 ].divide(SizedBox(width: 8.0)),
          //               ),
          //             ].divide(SizedBox(height: 12.0)),
          //           ),
          //           Column(
          //             mainAxisSize: MainAxisSize.min,
          //             crossAxisAlignment: CrossAxisAlignment.stretch,
          //             children: [
          //               FFButtonWidget(
          //                 onPressed: () {
          //                   NextScreen.iOS(context, LoginscreenWidget());
          //                   // print('Button pressed ...');
          //                 },
          //                 text: '가입하고 혜택받기',
          //                 options: FFButtonOptions(
          //                   width: double.infinity,
          //                   height: 50.0,
          //                   padding:
          //                       EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          //                   iconPadding:
          //                       EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          //                   color: FlutterFlowTheme.of(context).info,
          //                   textStyle:
          //                       FlutterFlowTheme.of(context).titleSmall.override(
          //                             fontFamily: 'Inter Tight',
          //                             color: FlutterFlowTheme.of(context).primary,
          //                             letterSpacing: 0.0,
          //                           ),
          //                   elevation: 0.0,
          //                   borderRadius: BorderRadius.circular(25.0),
          //                 ),
          //               ),
          //               RichText(
          //                 textScaler: MediaQuery.of(context).textScaler,
          //                 text: TextSpan(
          //                   children: [
          //                     TextSpan(
          //                       text: '이미 회원이신가요? ',
          //                       style:
          //                           FlutterFlowTheme.of(context).bodySmall.override(
          //                                 fontFamily: 'Inter',
          //                                 color: FlutterFlowTheme.of(context).info,
          //                                 letterSpacing: 0.0,
          //                               ),
          //                     ),
          //                     TextSpan(
          //                       text: '로그인',
          //                       style:
          //                           FlutterFlowTheme.of(context).bodySmall.override(
          //                                 fontFamily: 'Inter',
          //                                 color: Color(0xFFFFF9C4),
          //                                 letterSpacing: 0.0,
          //                               ),
          //                     )
          //                   ],
          //                   style: FlutterFlowTheme.of(context).bodySmall.override(
          //                         fontFamily: 'Inter',
          //                         letterSpacing: 0.0,
          //                       ),
          //                 ),
          //                 textAlign: TextAlign.center,
          //               ),
          //             ].divide(SizedBox(height: 16.0)),
          //           ),
          //         ].divide(SizedBox(height: 24.0)),
          //       ),
          //     ),
          //   ),
          // ),
        ));
  }

  buildPageView(BuildContext context) {
    return PageView(
      children: [
        buildOnboardingSlide(
          context,
          title: 'WELCOME',
          subtitle: '실시간 지식나눔, 셀핑',
          imageUrl:
              'https://via.placeholder.com/300x600', // Replace with actual URL
          headline: 'CELPING REQUEST',
          description: '전문가 상담, 급한 질문이 있다면\n셀핑에서 바로 해결하세요',
        ),
        buildOnboardingSlide(
          context,
          title: 'CELPING CONNECT',
          subtitle: '행복해지는 연결의 플랫폼',
          imageUrl:
              'https://via.placeholder.com/300x600', // Replace with actual URL
          headline: 'SHARE YOUR SKILLS',
          description: '지식과 경험을 공유하고, 함께 성장하세요',
        ),
        buildOnboardingSlide(
          context,
          title: 'CREATE PROFILE',
          subtitle: '나를 표현할 수 있는 프로필',
          imageUrl:
              'https://via.placeholder.com/300x600', // Replace with actual URL
          headline: 'BUILD YOUR PRESENCE',
          description: '활동 이력을 쌓고 나를 증명하세요',
        ),
        buildOnboardingSlide(
          context,
          title: 'POWERFUL SERVICE',
          subtitle: '비디오, 채팅, 음성상담 가능!',
          imageUrl:
              'https://via.placeholder.com/300x600', // Replace with actual URL
          headline: 'ANYWHERE, ANYTIME',
          description: '다양한 상담 방식으로 원하는 도움을 받으세요',
        ),
        buildOnboardingSlide(
          context,
          title: 'ENJOY CELPING LIFE',
          subtitle: '활동 후 수익은 현금으로 입출금~',
          imageUrl:
              'https://via.placeholder.com/300x600', // Replace with actual URL
          headline: 'GET REWARDED',
          description: '활동 후 적립된 포인트를 현금화하세요',
        ),
      ],
    );
  }
}
