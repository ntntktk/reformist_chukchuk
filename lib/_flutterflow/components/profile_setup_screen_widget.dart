import 'package:lms_app/_flutterflow/components/activity_selection_screen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_choice_chips.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'package:lms_app/_flutterflow/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'profile_setup_screen_model.dart';
export 'profile_setup_screen_model.dart';

class ProfileSetupScreenWidget extends StatefulWidget {
  /// 이 화면은 **프로필 정보 입력 화면**으로, 사용자가 활동 정보를 입력하고 완료할 수 있도록 설계되었습니다. 주요 구성은 다음과
  /// 같습니다:
  ///
  /// ---
  ///
  /// ### **화면 구성**
  /// 1. **화면 제목**: "프로필 정보 입력"으로 입력 단계임을 명확히 안내.
  /// 2. **활동 분야 선택**:
  ///    - "셀퍼활동분야 선택 (필수)"와 "활동분야 추가하기" 버튼으로 선택 가능.
  ///    - 선택된 활동 분야는 태그 형태로 표시되며, X 버튼으로 삭제 가능.
  /// 3. **주요 활동 지역**:
  ///    - 지역 인증 상태를 표시하며, 시/도 및 동 선택 가능.
  ///    - "위치인증 다시받기" 버튼 제공.
  /// 4. **소개 작성**:
  ///    - "프로필에 출력되는 자기소개입니다."라는 안내와 함께 자유 입력란 제공.
  /// 5. **활동 기본 시간 지정**:
  ///    - 시작 및 종료 시간을 선택하여 활동 가능 시간을 설정.
  /// 6. **포인트 정산 계좌 입력**:
  ///    - 은행 선택, 예금주 이름, 계좌번호 입력 필드 제공.
  /// 7. **하단 버튼**:
  ///    - "10 CELPY 받고 완료" 버튼으로 프로필 입력 완료를 유도.
  /// 8. **네비게이션 버튼**:
  ///    - 좌측 화살표(뒤로가기)와 우측 상단 `×`(종료) 아이콘 제공.
  ///
  /// ---
  ///
  /// ### **사용자 흐름**
  /// 사용자는 활동 분야, 지역, 자기소개, 활동 시간, 계좌 정보를 차례대로 입력하고 완료 버튼을 눌러 저장합니다.
  ///
  /// 추가적으로 구현 관련 정보가 필요하면 알려주세요! 😊
  const ProfileSetupScreenWidget({super.key});

  @override
  State<ProfileSetupScreenWidget> createState() =>
      _ProfileSetupScreenWidgetState();
}

class _ProfileSetupScreenWidgetState extends State<ProfileSetupScreenWidget> {
  late ProfileSetupScreenModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileSetupScreenModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    _model.textController3 ??= TextEditingController();
    _model.textFieldFocusNode3 ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  Widget buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildActivitySelectionSection(context),
              const SizedBox(height: 20.0),
              buildActivityAreaSection(context),
              const SizedBox(height: 20.0),
              buildIntroductionSection(context),
              const SizedBox(height: 20.0),
              buildActivityTimeSection(context),
              const SizedBox(height: 20.0),
              buildSettlementAccountSection(context),
              const SizedBox(height: 20.0),
              buildFinalButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildActivitySelectionSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '셀퍼활동분야 선택 (필수)',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Inter',
                letterSpacing: 0.0,
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 8.0),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FlutterFlowChoiceChips(
                multiselect: false,
                options: [
                  ChipData('청소'),
                  ChipData('이사'),
                  ChipData('펫케어'),
                  ChipData('배달'),
                  ChipData('심부름'),
                ],
                onChanged: (val) => safeSetState(
                    () => _model.choiceChipsValue = val?.firstOrNull),
                selectedChipStyle: ChipStyle(
                  backgroundColor: FlutterFlowTheme.of(context).primary,
                  textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Inter',
                        color: FlutterFlowTheme.of(context).info,
                        letterSpacing: 0.0,
                      ),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                unselectedChipStyle: ChipStyle(
                  backgroundColor: const Color(0xFFF1F4F8),
                  textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                        fontFamily: 'Inter',
                        color: FlutterFlowTheme.of(context).secondaryText,
                        letterSpacing: 0.0,
                      ),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                chipSpacing: 8.0,
                controller: _model.choiceChipsValueController ??=
                    FormFieldController<List<String>>([]),
              ),
              FFButtonWidget(
                onPressed: () {
                  print('Button pressed ...');
                },
                text: '+ 추가',
                options: FFButtonOptions(
                  width: 80.0,
                  height: 36.0,
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                        fontFamily: 'Inter',
                        color: FlutterFlowTheme.of(context).primary,
                      ),
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).primary,
                  ),
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildActivityAreaSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('주요 활동 지역'),
        const SizedBox(height: 8.0),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('서울특별시 강남구 삼성동'),
                FFButtonWidget(
                  onPressed: () {
                    print('위치인증 다시받기 pressed');
                  },
                  text: '위치인증 다시받기',
                  options: FFButtonOptions(
                    width: 120.0,
                    height: 36.0,
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Inter',
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).primary,
                    ),
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildIntroductionSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('소개 작성'),
        const SizedBox(height: 8.0),
        TextFormField(
          controller: _model.textController1,
          decoration: InputDecoration(
            hintText: '프로필에 출력되는 자기소개입니다.',
            filled: true,
            fillColor: const Color(0xFFF5F5F5),
            border: InputBorder.none,
          ),
          maxLines: 5,
          minLines: 3,
          validator: _model.textController1Validator.asValidator(context),
        ),
      ],
    );
  }

  Widget buildActivityTimeSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('활동 기본 시간'),
        const SizedBox(height: 8.0),
        Row(
          children: [
            timePicker(context, '09:00'),
            const SizedBox(width: 16.0),
            timePicker(context, '18:00'),
          ],
        ),
      ],
    );
  }

// Reusable Time Picker Widget
  Widget timePicker(BuildContext context, String time) {
    return Expanded(
      child: Container(
        height: 48.0,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(time),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSettlementAccountSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('포인트 정산 계좌'),
        const SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('은행 선택'),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
                const SizedBox(height: 12.0),
                TextFormField(
                  controller: _model.textController2,
                  decoration: const InputDecoration(
                    hintText: '예금주',
                    filled: true,
                    fillColor: Colors.white,
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 12.0),
                TextFormField(
                  controller: _model.textController3,
                  decoration: const InputDecoration(
                    hintText: '계좌번호 입력',
                    filled: true,
                    fillColor: Colors.white,
                    border: InputBorder.none,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildFinalButton(BuildContext context) {
    return FFButtonWidget(
      onPressed: () {
        NextScreen.iOS(context, ActivitySelectionScreenWidget());
        // print('10 CELPY 받고 완료 pressed');
      },
      text: '10 CELPY 받고 완료',
      options: FFButtonOptions(
        width: double.infinity,
        height: 56.0,
        color: FlutterFlowTheme.of(context).primary,
        textStyle: FlutterFlowTheme.of(context).titleSmall.override(
              fontFamily: 'Inter Tight',
              color: FlutterFlowTheme.of(context).info,
            ),
        borderRadius: BorderRadius.circular(28.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        automaticallyImplyLeading: true,
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: Icon(
        //     Icons.arrow_back_ios_rounded,
        //     // color: FlutterFlowTheme.of(context).primaryIcon,
        //     size: 24,
        //   ),
        //   iconSize: 24,
        // ),
        // title: Text(
        //   '프로필 정보 입력',
        //   style: FlutterFlowTheme.of(context).title3.override(
        //         fontFamily: 'Inter',
        //         color: FlutterFlowTheme.of(context).primaryColor,
        //         fontWeight: FontWeight.w600,
        //       ),
        // ),
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       print('IconButton pressed ...');
        //     },
        //     icon: Icon(
        //       Icons.close_rounded,
        //       // color: FlutterFlowTheme.of(context).primaryIcon,
        //       size: 24,
        //     ),
        //     iconSize: 24,
        //   )
        // ],
        centerTitle: true,
        elevation: 0,
      ),
      body: buildBody(context),
      // Padding(
      //   padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //   child: Container(
      //     width: double.infinity,
      //     decoration: BoxDecoration(
      //       color: FlutterFlowTheme.of(context).secondaryBackground,
      //       borderRadius: BorderRadius.circular(12.0),
      //     ),
      //     child: Padding(
      //       padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
      //       child: Column(
      //         mainAxisSize: MainAxisSize.min,
      //         children: [
      //           Column(
      //             mainAxisSize: MainAxisSize.min,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Text(
      //                 '셀퍼활동분야 선택 (필수)',
      //                 style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                       fontFamily: 'Inter',
      //                       letterSpacing: 0.0,
      //                       fontWeight: FontWeight.w600,
      //                     ),
      //               ),
      //               SingleChildScrollView(
      //                 scrollDirection: Axis.horizontal,
      //                 child: Row(
      //                   mainAxisSize: MainAxisSize.max,
      //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                   children: [
      //                     FlutterFlowChoiceChips(
      //                       options: [
      //                         ChipData('청소'),
      //                         ChipData('이사'),
      //                         ChipData('펫케어'),
      //                         ChipData('배달'),
      //                         ChipData('심부름')
      //                       ],
      //                       onChanged: (val) => safeSetState(() =>
      //                           _model.choiceChipsValue = val?.firstOrNull),
      //                       selectedChipStyle: ChipStyle(
      //                         backgroundColor:
      //                             FlutterFlowTheme.of(context).primary,
      //                         textStyle: FlutterFlowTheme.of(context)
      //                             .bodyMedium
      //                             .override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context).info,
      //                               letterSpacing: 0.0,
      //                             ),
      //                         iconColor:
      //                             FlutterFlowTheme.of(context).primaryText,
      //                         iconSize: 18.0,
      //                         elevation: 0.0,
      //                         borderRadius: BorderRadius.circular(20.0),
      //                       ),
      //                       unselectedChipStyle: ChipStyle(
      //                         backgroundColor: Color(0xFFF1F4F8),
      //                         textStyle: FlutterFlowTheme.of(context)
      //                             .bodySmall
      //                             .override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context)
      //                                   .secondaryText,
      //                               letterSpacing: 0.0,
      //                             ),
      //                         iconColor:
      //                             FlutterFlowTheme.of(context).primaryText,
      //                         iconSize: 18.0,
      //                         elevation: 0.0,
      //                         borderRadius: BorderRadius.circular(20.0),
      //                       ),
      //                       chipSpacing: 8.0,
      //                       rowSpacing: 8.0,
      //                       multiselect: false,
      //                       alignment: WrapAlignment.start,
      //                       controller: _model.choiceChipsValueController ??=
      //                           FormFieldController<List<String>>(
      //                         [],
      //                       ),
      //                       wrapped: true,
      //                     ),
      //                     FFButtonWidget(
      //                       onPressed: () {
      //                         print('Button pressed ...');
      //                       },
      //                       text: '+ 추가',
      //                       options: FFButtonOptions(
      //                         width: 80.0,
      //                         height: 36.0,
      //                         padding: EdgeInsetsDirectional.fromSTEB(
      //                             0.0, 0.0, 0.0, 0.0),
      //                         iconPadding: EdgeInsetsDirectional.fromSTEB(
      //                             0.0, 0.0, 0.0, 0.0),
      //                         color: FlutterFlowTheme.of(context)
      //                             .secondaryBackground,
      //                         textStyle: FlutterFlowTheme.of(context)
      //                             .bodySmall
      //                             .override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context).primary,
      //                               letterSpacing: 0.0,
      //                             ),
      //                         elevation: 0.0,
      //                         borderSide: BorderSide(
      //                           color: FlutterFlowTheme.of(context).primary,
      //                           width: 1.0,
      //                         ),
      //                         borderRadius: BorderRadius.circular(18.0),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ].divide(SizedBox(height: 8.0)),
      //           ),
      //           Column(
      //             mainAxisSize: MainAxisSize.min,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Padding(
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
      //                 child: Text(
      //                   '주요 활동 지역',
      //                   style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                         fontFamily: 'Inter',
      //                         letterSpacing: 0.0,
      //                         fontWeight: FontWeight.w600,
      //                       ),
      //                 ),
      //               ),
      //               Padding(
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
      //                 child: Container(
      //                   width: double.infinity,
      //                   decoration: BoxDecoration(
      //                     color: Color(0xFFF5F5F5),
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
      //                               '서울특별시 강남구 삼성동',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                           ],
      //                         ),
      //                         FFButtonWidget(
      //                           onPressed: () {
      //                             print('Button pressed ...');
      //                           },
      //                           text: '위치인증 다시받기',
      //                           options: FFButtonOptions(
      //                             width: 120.0,
      //                             height: 36.0,
      //                             padding: EdgeInsetsDirectional.fromSTEB(
      //                                 0.0, 0.0, 0.0, 0.0),
      //                             iconPadding: EdgeInsetsDirectional.fromSTEB(
      //                                 0.0, 0.0, 0.0, 0.0),
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryBackground,
      //                             textStyle: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color: FlutterFlowTheme.of(context)
      //                                       .primary,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                             elevation: 0.0,
      //                             borderSide: BorderSide(
      //                               color: FlutterFlowTheme.of(context).primary,
      //                               width: 1.0,
      //                             ),
      //                             borderRadius: BorderRadius.circular(18.0),
      //                           ),
      //                         ),
      //                       ].divide(SizedBox(width: 12.0)),
      //                     ),
      //                   ),
      //                 ),
      //               ),
      //             ].divide(SizedBox(height: 8.0)),
      //           ),
      //           Column(
      //             mainAxisSize: MainAxisSize.min,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Text(
      //                 '소개 작성',
      //                 style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                       fontFamily: 'Inter',
      //                       letterSpacing: 0.0,
      //                       fontWeight: FontWeight.w600,
      //                     ),
      //               ),
      //               TextFormField(
      //                 controller: _model.textController1,
      //                 focusNode: _model.textFieldFocusNode1,
      //                 autofocus: false,
      //                 obscureText: false,
      //                 decoration: InputDecoration(
      //                   hintText: '프로필에 출력되는 자기소개입니다.',
      //                   hintStyle:
      //                       FlutterFlowTheme.of(context).bodyMedium.override(
      //                             fontFamily: 'Inter',
      //                             letterSpacing: 0.0,
      //                           ),
      //                   enabledBorder: InputBorder.none,
      //                   focusedBorder: InputBorder.none,
      //                   errorBorder: InputBorder.none,
      //                   focusedErrorBorder: InputBorder.none,
      //                   filled: true,
      //                   fillColor: Color(0xFFF5F5F5),
      //                 ),
      //                 style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                       fontFamily: 'Inter',
      //                       letterSpacing: 0.0,
      //                     ),
      //                 maxLines: 5,
      //                 minLines: 3,
      //                 validator:
      //                     _model.textController1Validator.asValidator(context),
      //               ),
      //             ].divide(SizedBox(height: 8.0)),
      //           ),
      //           Column(
      //             mainAxisSize: MainAxisSize.min,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Text(
      //                 '활동 기본 시간',
      //                 style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                       fontFamily: 'Inter',
      //                       letterSpacing: 0.0,
      //                       fontWeight: FontWeight.w600,
      //                     ),
      //               ),
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                 children: [
      //                   Expanded(
      //                     child: Container(
      //                       height: 48.0,
      //                       decoration: BoxDecoration(
      //                         color: Color(0xFFF5F5F5),
      //                         borderRadius: BorderRadius.circular(8.0),
      //                       ),
      //                       child: Padding(
      //                         padding: EdgeInsetsDirectional.fromSTEB(
      //                             0.0, 12.0, 0.0, 12.0),
      //                         child: Row(
      //                           mainAxisSize: MainAxisSize.max,
      //                           mainAxisAlignment:
      //                               MainAxisAlignment.spaceBetween,
      //                           children: [
      //                             Text(
      //                               '09:00',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                             Icon(
      //                               Icons.arrow_drop_down,
      //                               color: FlutterFlowTheme.of(context)
      //                                   .primaryText,
      //                               size: 24.0,
      //                             ),
      //                           ],
      //                         ),
      //                       ),
      //                     ),
      //                   ),
      //                   Expanded(
      //                     child: Container(
      //                       height: 48.0,
      //                       decoration: BoxDecoration(
      //                         color: Color(0xFFF5F5F5),
      //                         borderRadius: BorderRadius.circular(8.0),
      //                       ),
      //                       child: Padding(
      //                         padding: EdgeInsetsDirectional.fromSTEB(
      //                             0.0, 12.0, 0.0, 12.0),
      //                         child: Row(
      //                           mainAxisSize: MainAxisSize.max,
      //                           mainAxisAlignment:
      //                               MainAxisAlignment.spaceBetween,
      //                           children: [
      //                             Text(
      //                               '18:00',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                             Icon(
      //                               Icons.arrow_drop_down,
      //                               color: FlutterFlowTheme.of(context)
      //                                   .primaryText,
      //                               size: 24.0,
      //                             ),
      //                           ],
      //                         ),
      //                       ),
      //                     ),
      //                   ),
      //                 ].divide(SizedBox(width: 16.0)),
      //               ),
      //             ].divide(SizedBox(height: 8.0)),
      //           ),
      //           Column(
      //             mainAxisSize: MainAxisSize.min,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Padding(
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
      //                 child: Text(
      //                   '포인트 정산 계좌',
      //                   style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                         fontFamily: 'Inter',
      //                         letterSpacing: 0.0,
      //                         fontWeight: FontWeight.w600,
      //                       ),
      //                 ),
      //               ),
      //               Padding(
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
      //                 child: Container(
      //                   width: double.infinity,
      //                   decoration: BoxDecoration(
      //                     color: Color(0xFFF5F5F5),
      //                     borderRadius: BorderRadius.circular(8.0),
      //                   ),
      //                   child: Padding(
      //                     padding: EdgeInsets.all(16.0),
      //                     child: Column(
      //                       mainAxisSize: MainAxisSize.max,
      //                       children: [
      //                         Row(
      //                           mainAxisSize: MainAxisSize.max,
      //                           mainAxisAlignment:
      //                               MainAxisAlignment.spaceBetween,
      //                           children: [
      //                             Text(
      //                               '은행 선택',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                             Icon(
      //                               Icons.arrow_drop_down,
      //                               color: FlutterFlowTheme.of(context)
      //                                   .primaryText,
      //                               size: 24.0,
      //                             ),
      //                           ],
      //                         ),
      //                         TextFormField(
      //                           controller: _model.textController2,
      //                           focusNode: _model.textFieldFocusNode2,
      //                           autofocus: false,
      //                           obscureText: false,
      //                           decoration: InputDecoration(
      //                             hintText: '예금주',
      //                             hintStyle: FlutterFlowTheme.of(context)
      //                                 .bodyMedium
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                             enabledBorder: InputBorder.none,
      //                             focusedBorder: InputBorder.none,
      //                             errorBorder: InputBorder.none,
      //                             focusedErrorBorder: InputBorder.none,
      //                             filled: true,
      //                             fillColor: FlutterFlowTheme.of(context)
      //                                 .secondaryBackground,
      //                           ),
      //                           style: FlutterFlowTheme.of(context)
      //                               .bodyMedium
      //                               .override(
      //                                 fontFamily: 'Inter',
      //                                 letterSpacing: 0.0,
      //                               ),
      //                           validator: _model.textController2Validator
      //                               .asValidator(context),
      //                         ),
      //                         TextFormField(
      //                           controller: _model.textController3,
      //                           focusNode: _model.textFieldFocusNode3,
      //                           autofocus: false,
      //                           obscureText: false,
      //                           decoration: InputDecoration(
      //                             hintText: '계좌번호 입력',
      //                             hintStyle: FlutterFlowTheme.of(context)
      //                                 .bodyMedium
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                             enabledBorder: InputBorder.none,
      //                             focusedBorder: InputBorder.none,
      //                             errorBorder: InputBorder.none,
      //                             focusedErrorBorder: InputBorder.none,
      //                             filled: true,
      //                             fillColor: FlutterFlowTheme.of(context)
      //                                 .secondaryBackground,
      //                           ),
      //                           style: FlutterFlowTheme.of(context)
      //                               .bodyMedium
      //                               .override(
      //                                 fontFamily: 'Inter',
      //                                 letterSpacing: 0.0,
      //                               ),
      //                           validator: _model.textController3Validator
      //                               .asValidator(context),
      //                         ),
      //                       ].divide(SizedBox(height: 12.0)),
      //                     ),
      //                   ),
      //                 ),
      //               ),
      //             ].divide(SizedBox(height: 8.0)),
      //           ),
      //           FFButtonWidget(
      //             onPressed: () {
      //               NextScreen.iOS(context, ActivitySelectionScreenWidget());
      //               // print('Button pressed ...');
      //             },
      //             text: '10 CELPY 받고 완료',
      //             options: FFButtonOptions(
      //               width: double.infinity,
      //               height: 56.0,
      //               padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //               iconPadding:
      //                   EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //               color: FlutterFlowTheme.of(context).primary,
      //               textStyle: FlutterFlowTheme.of(context).titleSmall.override(
      //                     fontFamily: 'Inter Tight',
      //                     color: FlutterFlowTheme.of(context).info,
      //                     letterSpacing: 0.0,
      //                   ),
      //               elevation: 0.0,
      //               borderRadius: BorderRadius.circular(28.0),
      //             ),
      //           ),
      //         ].divide(SizedBox(height: 20.0)),
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}
