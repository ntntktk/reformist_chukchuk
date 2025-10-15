import 'package:lms_app/_flutterflow/components/whatis_celper_screen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'interest_selection_screen_model.dart';
export 'interest_selection_screen_model.dart';

class InterestSelectionScreenWidget extends StatefulWidget {
  /// 1. **타이틀**: "WHAT IS YOUR FAVORITE?"로 사용자의 관심사를 선택하도록 유도.
  /// 2. **부가 설명**: "총 5개를 선택해주세요..."로 선택 지침을 명확히 제시.
  /// 3. **닫기 버튼**: 우측 상단 `×` 아이콘으로 화면 종료 가능.
  /// 4. **카테고리 버튼**: 12개의 원형 버튼으로 봉사지원, 길안내, 여행 등 관심사 제공.
  /// 5. **선택 피드백**: 선택된 버튼은 파란색 테두리로 강조.
  /// 6. **하단 버튼**: "5 CELPY 받고 다음단계로 이동"으로 다음 단계로 진행 유도.
  /// 7. **배경 디자인**: 보라색 그라데이션 배경과 초록 곡선으로 부드러운 느낌 연출.
  /// 8. **사용자 흐름**: 관심사 선택 후 하단 버튼으로 다음 단계로 이동.
  const InterestSelectionScreenWidget({super.key});

  @override
  State<InterestSelectionScreenWidget> createState() =>
      _InterestSelectionScreenWidgetState();
}

class _InterestSelectionScreenWidgetState
    extends State<InterestSelectionScreenWidget> {
  late InterestSelectionScreenModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InterestSelectionScreenModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  Widget buildBody(BuildContext context, InterestSelectionScreenModel model) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Image.asset('assets/images/background.png').image,
          fit: BoxFit.cover,
        ),
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'WHAT IS YOUR FAVORITE?',
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                fontFamily: 'Inter Tight',
                                letterSpacing: 0.0,
                              ),
                    ),
                    Text(
                      '총 5개를 선택해주세요...',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Inter',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ],
                ),
                FlutterFlowIconButton(
                  borderColor: Colors.transparent,
                  borderRadius: 20.0,
                  buttonSize: 40.0,
                  fillColor: Color(0x1A000000),
                  icon: Icon(
                    Icons.close_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  onPressed: () {
                    print('IconButton pressed ...');
                  },
                ),
              ].divide(SizedBox(width: 16.0)),
            ),
            Container(
              width: double.infinity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildCategoryButton(
                        context,
                        icon: Icons.volunteer_activism,
                        label: '봉사지원',
                        isSelected: true,
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.directions,
                        label: '길안내',
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.card_travel,
                        label: '여행',
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_esports,
                        label: '게임',
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.music_note,
                        label: '음악',
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_basketball,
                        label: '스포츠',
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_soccer,
                        label: '축구',
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_volleyball,
                        label: '배구',
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_tennis,
                        label: '테니스',
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_rugby,
                        label: '럭비',
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_golf,
                        label: '골프',
                      ),
                      buildCategoryButton(
                        context,
                        icon: Icons.sports_baseball,
                        label: '야구',
                      ),
                    ],
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
            Spacer(),
            FFButtonWidget(
              onPressed: () {
                NextScreen.iOS(context, WhatisCelperScreenWidget());
              },
              text: '5 CELPY 받고 다음단계로 이동',
              options: FFButtonOptions(
                width: double.infinity,
                height: 56.0,
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: FlutterFlowTheme.of(context).primary,
                textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                      fontFamily: 'Inter Tight',
                      color: FlutterFlowTheme.of(context).info,
                      letterSpacing: 0.0,
                    ),
                elevation: 0.0,
                borderRadius: BorderRadius.circular(28.0),
              ),
            ),
          ].divide(SizedBox(height: 24.0)),
        ),
      ),
    );
  }

  Widget buildCategoryButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    bool isSelected = false,
  }) {
    bool isSelected = _model.selectedCategories.contains(label);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _model.selectedCategories.remove(label);
          } else if (_model.selectedCategories.length < 5) {
            _model.selectedCategories.add(label);
          } else {
            print("최대 5개만 선택 가능합니다.");
          }
        });
      },
      child: Container(
        width: 90.0,
        height: 90.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(45.0),
          border: Border.all(
            color: isSelected
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).alternate,
            width: isSelected ? 2.0 : 1.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? FlutterFlowTheme.of(context).primary
                    : FlutterFlowTheme.of(context).secondaryText,
                size: 32.0,
              ),
              Text(
                label,
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).bodySmall.override(
                      fontFamily: 'Inter',
                      letterSpacing: 0.0,
                    ),
              ),
            ].divide(SizedBox(height: 8.0)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        automaticallyImplyLeading: false,
        // actions: [
        //   FlutterFlowIconButton(
        //     borderColor: Colors.transparent,
        //     borderRadius: 20.0,
        //     buttonSize: 40.0,
        //     fillColor: Color(0x1A000000),
        //     icon: Icon(
        //       Icons.close_rounded,
        //       color: FlutterFlowTheme.of(context).primaryText,
        //       size: 24.0,
        //     ),
        //     onPressed: () {
        //       print('IconButton pressed ...');
        //     },
        //   )
        // ],
        centerTitle: false,
        elevation: 0.0,
      ),
      body: buildBody(context, _model),
      // Container(
      //   width: double.infinity,
      //   decoration: BoxDecoration(
      //     color: FlutterFlowTheme.of(context).secondaryBackground,
      //     borderRadius: BorderRadius.circular(16.0),
      //   ),
      //   child: Padding(
      //     padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
      //     child: Column(
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //         Row(
      //           mainAxisSize: MainAxisSize.max,
      //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //           children: [
      //             Column(
      //               mainAxisSize: MainAxisSize.max,
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               children: [
      //                 Text(
      //                   'WHAT IS YOUR FAVORITE?',
      //                   style:
      //                       FlutterFlowTheme.of(context).headlineSmall.override(
      //                             fontFamily: 'Inter Tight',
      //                             letterSpacing: 0.0,
      //                           ),
      //                 ),
      //                 Text(
      //                   '총 5개를 선택해주세요...',
      //                   style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                         fontFamily: 'Inter',
      //                         color: FlutterFlowTheme.of(context).secondaryText,
      //                         letterSpacing: 0.0,
      //                       ),
      //                 ),
      //               ],
      //             ),
      //             FlutterFlowIconButton(
      //               borderColor: Colors.transparent,
      //               borderRadius: 20.0,
      //               buttonSize: 40.0,
      //               fillColor: Color(0x1A000000),
      //               icon: Icon(
      //                 Icons.close_rounded,
      //                 color: FlutterFlowTheme.of(context).primaryText,
      //                 size: 24.0,
      //               ),
      //               onPressed: () {
      //                 print('IconButton pressed ...');
      //               },
      //             ),
      //           ].divide(SizedBox(width: 16.0)),
      //         ),
      //         Container(
      //           width: double.infinity,
      //           child: Column(
      //             mainAxisSize: MainAxisSize.min,
      //             children: [
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //                 children: [
      //                   Container(
      //                     width: 90.0,
      //                     height: 90.0,
      //                     decoration: BoxDecoration(
      //                       color: FlutterFlowTheme.of(context)
      //                           .secondaryBackground,
      //                       borderRadius: BorderRadius.circular(45.0),
      //                       border: Border.all(
      //                         color: FlutterFlowTheme.of(context).primary,
      //                         width: 2.0,
      //                       ),
      //                     ),
      //                     child: Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           12.0, 12.0, 12.0, 12.0),
      //                       child: Column(
      //                         mainAxisSize: MainAxisSize.max,
      //                         mainAxisAlignment: MainAxisAlignment.center,
      //                         children: [
      //                           Icon(
      //                             Icons.volunteer_activism,
      //                             color: FlutterFlowTheme.of(context).primary,
      //                             size: 32.0,
      //                           ),
      //                           Text(
      //                             '봉사지원',
      //                             textAlign: TextAlign.center,
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(height: 8.0)),
      //                       ),
      //                     ),
      //                   ),
      //                   Container(
      //                     width: 90.0,
      //                     height: 90.0,
      //                     decoration: BoxDecoration(
      //                       color: FlutterFlowTheme.of(context)
      //                           .secondaryBackground,
      //                       borderRadius: BorderRadius.circular(45.0),
      //                       border: Border.all(
      //                         color: FlutterFlowTheme.of(context).alternate,
      //                         width: 1.0,
      //                       ),
      //                     ),
      //                     child: Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           12.0, 12.0, 12.0, 12.0),
      //                       child: Column(
      //                         mainAxisSize: MainAxisSize.max,
      //                         mainAxisAlignment: MainAxisAlignment.center,
      //                         children: [
      //                           Icon(
      //                             Icons.directions,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 32.0,
      //                           ),
      //                           Text(
      //                             '길안내',
      //                             textAlign: TextAlign.center,
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(height: 8.0)),
      //                       ),
      //                     ),
      //                   ),
      //                   Container(
      //                     width: 90.0,
      //                     height: 90.0,
      //                     decoration: BoxDecoration(
      //                       color: FlutterFlowTheme.of(context)
      //                           .secondaryBackground,
      //                       borderRadius: BorderRadius.circular(45.0),
      //                       border: Border.all(
      //                         color: FlutterFlowTheme.of(context).alternate,
      //                         width: 1.0,
      //                       ),
      //                     ),
      //                     child: Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           12.0, 12.0, 12.0, 12.0),
      //                       child: Column(
      //                         mainAxisSize: MainAxisSize.max,
      //                         mainAxisAlignment: MainAxisAlignment.center,
      //                         children: [
      //                           Icon(
      //                             Icons.card_travel,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 32.0,
      //                           ),
      //                           Text(
      //                             '여행',
      //                             textAlign: TextAlign.center,
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(height: 8.0)),
      //                       ),
      //                     ),
      //                   ),
      //                 ],
      //               ),
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //                 children: [
      //                   Container(
      //                     width: 90.0,
      //                     height: 90.0,
      //                     decoration: BoxDecoration(
      //                       color: FlutterFlowTheme.of(context)
      //                           .secondaryBackground,
      //                       borderRadius: BorderRadius.circular(45.0),
      //                       border: Border.all(
      //                         color: FlutterFlowTheme.of(context).alternate,
      //                         width: 1.0,
      //                       ),
      //                     ),
      //                     child: Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           12.0, 12.0, 12.0, 12.0),
      //                       child: Column(
      //                         mainAxisSize: MainAxisSize.max,
      //                         mainAxisAlignment: MainAxisAlignment.center,
      //                         children: [
      //                           Icon(
      //                             Icons.sports_esports,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 32.0,
      //                           ),
      //                           Text(
      //                             '게임',
      //                             textAlign: TextAlign.center,
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(height: 8.0)),
      //                       ),
      //                     ),
      //                   ),
      //                   Container(
      //                     width: 90.0,
      //                     height: 90.0,
      //                     decoration: BoxDecoration(
      //                       color: FlutterFlowTheme.of(context)
      //                           .secondaryBackground,
      //                       borderRadius: BorderRadius.circular(45.0),
      //                       border: Border.all(
      //                         color: FlutterFlowTheme.of(context).alternate,
      //                         width: 1.0,
      //                       ),
      //                     ),
      //                     child: Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           12.0, 12.0, 12.0, 12.0),
      //                       child: Column(
      //                         mainAxisSize: MainAxisSize.max,
      //                         mainAxisAlignment: MainAxisAlignment.center,
      //                         children: [
      //                           Icon(
      //                             Icons.music_note,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 32.0,
      //                           ),
      //                           Text(
      //                             '음악',
      //                             textAlign: TextAlign.center,
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(height: 8.0)),
      //                       ),
      //                     ),
      //                   ),
      //                   Container(
      //                     width: 90.0,
      //                     height: 90.0,
      //                     decoration: BoxDecoration(
      //                       color: FlutterFlowTheme.of(context)
      //                           .secondaryBackground,
      //                       borderRadius: BorderRadius.circular(45.0),
      //                       border: Border.all(
      //                         color: FlutterFlowTheme.of(context).alternate,
      //                         width: 1.0,
      //                       ),
      //                     ),
      //                     child: Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           12.0, 12.0, 12.0, 12.0),
      //                       child: Column(
      //                         mainAxisSize: MainAxisSize.max,
      //                         mainAxisAlignment: MainAxisAlignment.center,
      //                         children: [
      //                           Icon(
      //                             Icons.sports_basketball,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 32.0,
      //                           ),
      //                           Text(
      //                             '스포츠',
      //                             textAlign: TextAlign.center,
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(height: 8.0)),
      //                       ),
      //                     ),
      //                   ),
      //                 ],
      //               ),
      //             ].divide(SizedBox(height: 16.0)),
      //           ),
      //         ),
      //         FFButtonWidget(
      //           onPressed: () {
      //             NextScreen.iOS(context, WhatisCelperScreenWidget());
      //             // print('Button pressed ...');
      //           },
      //           text: '5 CELPY 받고 다음단계로 이동',
      //           options: FFButtonOptions(
      //             width: double.infinity,
      //             height: 56.0,
      //             padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //             iconPadding:
      //                 EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //             color: FlutterFlowTheme.of(context).primary,
      //             textStyle: FlutterFlowTheme.of(context).titleSmall.override(
      //                   fontFamily: 'Inter Tight',
      //                   color: FlutterFlowTheme.of(context).info,
      //                   letterSpacing: 0.0,
      //                 ),
      //             elevation: 0.0,
      //             borderRadius: BorderRadius.circular(28.0),
      //           ),
      //         ),
      //       ].divide(SizedBox(height: 24.0)),
      //     ),
      //   ),
      // ),
    );
  }
}
