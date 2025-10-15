import 'package:lms_app/_flutterflow/components/main_screen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_choice_chips.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'package:lms_app/_flutterflow/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/core/home.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'activity_selection_screen_model.dart';
export 'activity_selection_screen_model.dart';

class ActivitySelectionScreenWidget extends StatefulWidget {
  /// 1. **타이틀**: "셀핑활동분야 선택"으로 화면의 목적을 명확히 전달.
  /// 2. **카테고리 탭**: "봉사지원, 길안내, 여행" 등 다양한 활동 분야를 선택 가능.
  /// 3. **선택된 키워드 리스트**: 선택한 키워드는 체크 표시와 함께 `X` 버튼으로 삭제 가능.
  /// 4. **키워드 추가**: "나만의 키워드 추가" 입력란과 `+` 버튼으로 커스텀 키워드 추가 가능.
  /// 5. **제한 안내**: 최대 10개의 키워드를 추가할 수 있다는 설명 제공.
  /// 6. **하단 버튼**: "선택 완료" 버튼으로 설정을 저장하고 다음 단계로 이동 유도.
  /// 7. **디자인 요소**: 보라색과 흰색 테마로 깔끔하고 직관적인 UI 제공.
  /// 8. **사용자 흐름**: 카테고리를 선택하고 키워드를 추가하거나 삭제한 후 저장.
  const ActivitySelectionScreenWidget({super.key});

  @override
  State<ActivitySelectionScreenWidget> createState() =>
      _ActivitySelectionScreenWidgetState();
}

class _ActivitySelectionScreenWidgetState
    extends State<ActivitySelectionScreenWidget> {
  late ActivitySelectionScreenModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActivitySelectionScreenModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  Widget buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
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
              buildTitleSection(context),
              const SizedBox(height: 20.0),
              buildChoiceChipsSection(context),
              const SizedBox(height: 20.0),
              buildSelectedKeywordsSection(context),
              const SizedBox(height: 20.0),
              buildCustomKeywordInputSection(context),
              const SizedBox(height: 20.0),
              buildKeywordLimitNotice(context),
              const SizedBox(height: 20.0),
              buildCompleteButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTitleSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Text(
        '셀핑활동분야 선택',
        style: FlutterFlowTheme.of(context).headlineSmall.override(
              fontFamily: 'Inter Tight',
              letterSpacing: 0.0,
            ),
      ),
    );
  }

  Widget buildChoiceChipsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: FlutterFlowChoiceChips(
        options: [
          ChipData('봉사지원'),
          ChipData('길안내'),
          ChipData('여행'),
          ChipData('교육'),
          ChipData('문화예술'),
          ChipData('운동'),
          ChipData('취미'),
        ],
        onChanged: (val) =>
            safeSetState(() => _model.choiceChipsValue = val?.firstOrNull),
        selectedChipStyle: ChipStyle(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Inter',
                color: FlutterFlowTheme.of(context).info,
                fontSize: 14.0,
                letterSpacing: 0.0,
              ),
          borderRadius: BorderRadius.circular(20.0),
        ),
        unselectedChipStyle: ChipStyle(
          backgroundColor: const Color(0xFFF1F4F8),
          textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                fontFamily: 'Inter',
                color: FlutterFlowTheme.of(context).secondaryText,
                fontSize: 14.0,
                letterSpacing: 0.0,
              ),
          borderRadius: BorderRadius.circular(20.0),
        ),
        chipSpacing: 8.0,
        rowSpacing: 12.0,
        multiselect: false,
        alignment: WrapAlignment.start,
        controller: _model.choiceChipsValueController ??=
            FormFieldController<List<String>>([]),
        wrapped: true,
      ),
    );
  }

  Widget buildSelectedKeywordsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '선택된 키워드',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Inter',
                  color: FlutterFlowTheme.of(context).secondaryText,
                  letterSpacing: 0.0,
                ),
          ),
          Wrap(
            spacing: 8.0,
            runSpacing: 12.0,
            children: [
              buildKeywordChip(context, '봉사지원'),
              buildKeywordChip(context, '길안내'),
            ],
          ),
        ],
      ),
    );
  }

// Helper Function for Keyword Chips
  Widget buildKeywordChip(BuildContext context, String keyword) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primary,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              keyword,
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).info,
                    letterSpacing: 0.0,
                  ),
            ),
            FlutterFlowIconButton(
              buttonSize: 20.0,
              icon: Icon(
                Icons.close,
                color: FlutterFlowTheme.of(context).info,
                size: 16.0,
              ),
              onPressed: () {
                print('$keyword removed');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCustomKeywordInputSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF1F4F8),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _model.textController,
                  focusNode: _model.textFieldFocusNode,
                  decoration: InputDecoration(
                    hintText: '나만의 키워드 추가',
                    border: InputBorder.none,
                  ),
                ),
              ),
              FlutterFlowIconButton(
                buttonSize: 40.0,
                icon: Icon(
                  Icons.add,
                  color: FlutterFlowTheme.of(context).info,
                ),
                onPressed: () {
                  print('Custom keyword added');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildKeywordLimitNotice(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Text(
        '* 최대 10개까지 키워드를 추가할 수 있습니다',
        style: FlutterFlowTheme.of(context).bodySmall.override(
              fontFamily: 'Inter',
              color: FlutterFlowTheme.of(context).secondaryText,
              letterSpacing: 0.0,
            ),
      ),
    );
  }

  Widget buildCompleteButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: FFButtonWidget(
        onPressed: () {
          NextScreen.iOS(context, Home());
          print('Selection Complete');
        },
        text: '선택 완료',
        options: FFButtonOptions(
          width: double.infinity,
          height: 50.0,
          color: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Inter Tight',
                color: FlutterFlowTheme.of(context).info,
                letterSpacing: 0.0,
              ),
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          // title: Text('셀핑활동분야 선택'),
          ),
      body: buildBody(context),
      // Padding(
      //   padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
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
      //           Padding(
      //             padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //             child: Text(
      //               '셀핑활동분야 선택',
      //               style: FlutterFlowTheme.of(context).headlineSmall.override(
      //                     fontFamily: 'Inter Tight',
      //                     letterSpacing: 0.0,
      //                   ),
      //             ),
      //           ),
      //           Padding(
      //             padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //             child: FlutterFlowChoiceChips(
      //               options: [
      //                 ChipData('봉사지원'),
      //                 ChipData('길안내'),
      //                 ChipData('여행'),
      //                 ChipData('교육'),
      //                 ChipData('문화예술'),
      //                 ChipData('운동'),
      //                 ChipData('취미')
      //               ],
      //               onChanged: (val) => safeSetState(
      //                   () => _model.choiceChipsValue = val?.firstOrNull),
      //               selectedChipStyle: ChipStyle(
      //                 backgroundColor: FlutterFlowTheme.of(context).primary,
      //                 textStyle:
      //                     FlutterFlowTheme.of(context).bodyMedium.override(
      //                           fontFamily: 'Inter',
      //                           color: FlutterFlowTheme.of(context).info,
      //                           fontSize: 14.0,
      //                           letterSpacing: 0.0,
      //                         ),
      //                 iconColor: FlutterFlowTheme.of(context).primaryText,
      //                 iconSize: 18.0,
      //                 elevation: 0.0,
      //                 borderRadius: BorderRadius.circular(20.0),
      //               ),
      //               unselectedChipStyle: ChipStyle(
      //                 backgroundColor: Color(0xFFF1F4F8),
      //                 textStyle: FlutterFlowTheme.of(context)
      //                     .bodySmall
      //                     .override(
      //                       fontFamily: 'Inter',
      //                       color: FlutterFlowTheme.of(context).secondaryText,
      //                       fontSize: 14.0,
      //                       letterSpacing: 0.0,
      //                     ),
      //                 iconColor: FlutterFlowTheme.of(context).primaryText,
      //                 iconSize: 18.0,
      //                 elevation: 0.0,
      //                 borderRadius: BorderRadius.circular(20.0),
      //               ),
      //               chipSpacing: 8.0,
      //               rowSpacing: 12.0,
      //               multiselect: false,
      //               alignment: WrapAlignment.start,
      //               controller: _model.choiceChipsValueController ??=
      //                   FormFieldController<List<String>>(
      //                 [],
      //               ),
      //               wrapped: true,
      //             ),
      //           ),
      //           Padding(
      //             padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //             child: Column(
      //               mainAxisSize: MainAxisSize.min,
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               children: [
      //                 Text(
      //                   '선택된 키워드',
      //                   style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                         fontFamily: 'Inter',
      //                         color: FlutterFlowTheme.of(context).secondaryText,
      //                         letterSpacing: 0.0,
      //                       ),
      //                 ),
      //                 Wrap(
      //                   spacing: 8.0,
      //                   runSpacing: 0.0,
      //                   alignment: WrapAlignment.start,
      //                   crossAxisAlignment: WrapCrossAlignment.start,
      //                   direction: Axis.horizontal,
      //                   runAlignment: WrapAlignment.start,
      //                   verticalDirection: VerticalDirection.down,
      //                   clipBehavior: Clip.none,
      //                   children: [
      //                     Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           8.0, 12.0, 8.0, 12.0),
      //                       child: Container(
      //                         decoration: BoxDecoration(
      //                           color: FlutterFlowTheme.of(context).primary,
      //                           borderRadius: BorderRadius.circular(20.0),
      //                         ),
      //                         child: Padding(
      //                           padding: EdgeInsets.all(12.0),
      //                           child: Row(
      //                             mainAxisSize: MainAxisSize.max,
      //                             children: [
      //                               Text(
      //                                 '봉사지원',
      //                                 style: FlutterFlowTheme.of(context)
      //                                     .bodySmall
      //                                     .override(
      //                                       fontFamily: 'Inter',
      //                                       color: FlutterFlowTheme.of(context)
      //                                           .info,
      //                                       letterSpacing: 0.0,
      //                                     ),
      //                               ),
      //                               FlutterFlowIconButton(
      //                                 buttonSize: 20.0,
      //                                 icon: Icon(
      //                                   Icons.close,
      //                                   color:
      //                                       FlutterFlowTheme.of(context).info,
      //                                   size: 16.0,
      //                                 ),
      //                                 onPressed: () {
      //                                   print('IconButton pressed ...');
      //                                 },
      //                               ),
      //                             ].divide(SizedBox(width: 8.0)),
      //                           ),
      //                         ),
      //                       ),
      //                     ),
      //                     Padding(
      //                       padding: EdgeInsetsDirectional.fromSTEB(
      //                           8.0, 12.0, 8.0, 12.0),
      //                       child: Container(
      //                         decoration: BoxDecoration(
      //                           color: FlutterFlowTheme.of(context).primary,
      //                           borderRadius: BorderRadius.circular(20.0),
      //                         ),
      //                         child: Padding(
      //                           padding: EdgeInsets.all(12.0),
      //                           child: Row(
      //                             mainAxisSize: MainAxisSize.max,
      //                             children: [
      //                               Text(
      //                                 '길안내',
      //                                 style: FlutterFlowTheme.of(context)
      //                                     .bodySmall
      //                                     .override(
      //                                       fontFamily: 'Inter',
      //                                       color: FlutterFlowTheme.of(context)
      //                                           .info,
      //                                       letterSpacing: 0.0,
      //                                     ),
      //                               ),
      //                               FlutterFlowIconButton(
      //                                 buttonSize: 20.0,
      //                                 icon: Icon(
      //                                   Icons.close,
      //                                   color:
      //                                       FlutterFlowTheme.of(context).info,
      //                                   size: 16.0,
      //                                 ),
      //                                 onPressed: () {
      //                                   print('IconButton pressed ...');
      //                                 },
      //                               ),
      //                             ].divide(SizedBox(width: 8.0)),
      //                           ),
      //                         ),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ].divide(SizedBox(height: 12.0)),
      //             ),
      //           ),
      //           Padding(
      //             padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //             child: Container(
      //               decoration: BoxDecoration(
      //                 color: Color(0xFFF1F4F8),
      //                 borderRadius: BorderRadius.circular(12.0),
      //               ),
      //               child: Padding(
      //                 padding: EdgeInsets.all(12.0),
      //                 child: Row(
      //                   mainAxisSize: MainAxisSize.max,
      //                   children: [
      //                     Expanded(
      //                       child: TextFormField(
      //                         controller: _model.textController,
      //                         focusNode: _model.textFieldFocusNode,
      //                         autofocus: false,
      //                         obscureText: false,
      //                         decoration: InputDecoration(
      //                           hintText: '나만의 키워드 추가',
      //                           hintStyle: FlutterFlowTheme.of(context)
      //                               .bodyLarge
      //                               .override(
      //                                 fontFamily: 'Inter',
      //                                 letterSpacing: 0.0,
      //                               ),
      //                           enabledBorder: InputBorder.none,
      //                           focusedBorder: InputBorder.none,
      //                           errorBorder: InputBorder.none,
      //                           focusedErrorBorder: InputBorder.none,
      //                           filled: true,
      //                         ),
      //                         style: FlutterFlowTheme.of(context)
      //                             .bodyLarge
      //                             .override(
      //                               fontFamily: 'Inter',
      //                               letterSpacing: 0.0,
      //                             ),
      //                         validator: _model.textControllerValidator
      //                             .asValidator(context),
      //                       ),
      //                     ),
      //                     FlutterFlowIconButton(
      //                       borderRadius: 20.0,
      //                       buttonSize: 40.0,
      //                       fillColor: FlutterFlowTheme.of(context).primary,
      //                       icon: Icon(
      //                         Icons.add,
      //                         color: FlutterFlowTheme.of(context).info,
      //                         size: 24.0,
      //                       ),
      //                       onPressed: () {
      //                         print('IconButton pressed ...');
      //                       },
      //                     ),
      //                   ].divide(SizedBox(width: 12.0)),
      //                 ),
      //               ),
      //             ),
      //           ),
      //           Padding(
      //             padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //             child: Text(
      //               '* 최대 10개까지 키워드를 추가할 수 있습니다',
      //               style: FlutterFlowTheme.of(context).bodySmall.override(
      //                     fontFamily: 'Inter',
      //                     color: FlutterFlowTheme.of(context).secondaryText,
      //                     letterSpacing: 0.0,
      //                   ),
      //             ),
      //           ),
      //           Padding(
      //             padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //             child: FFButtonWidget(
      //               onPressed: () {
      //                 NextScreen.iOS(
      //                   context,
      //                   Home(),
      //                   // MainScreenWidget(),
      //                 );
      //                 // print('Button pressed ...');
      //               },
      //               text: '선택 완료',
      //               options: FFButtonOptions(
      //                 width: double.infinity,
      //                 height: 50.0,
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //                 iconPadding:
      //                     EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //                 color: FlutterFlowTheme.of(context).primary,
      //                 textStyle:
      //                     FlutterFlowTheme.of(context).titleSmall.override(
      //                           fontFamily: 'Inter Tight',
      //                           color: FlutterFlowTheme.of(context).info,
      //                           letterSpacing: 0.0,
      //                         ),
      //                 elevation: 0.0,
      //                 borderRadius: BorderRadius.circular(25.0),
      //               ),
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
