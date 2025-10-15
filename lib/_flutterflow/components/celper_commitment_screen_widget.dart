import 'package:lms_app/_flutterflow/components/profile_setup_screen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'celper_commitment_screen_model.dart';
export 'celper_commitment_screen_model.dart';

class CelperCommitmentScreenWidget extends StatefulWidget {
  /// Celper Commitment Screen
  const CelperCommitmentScreenWidget({super.key});

  @override
  State<CelperCommitmentScreenWidget> createState() =>
      _CelperCommitmentScreenWidgetState();
}

class _CelperCommitmentScreenWidgetState
    extends State<CelperCommitmentScreenWidget> {
  late CelperCommitmentScreenModel _model;

  // 각 서약의 체크 상태를 관리하는 ValueNotifier 생성
  final ValueNotifier<bool> warmCommitment = ValueNotifier(false);
  final ValueNotifier<bool> honestCommitment = ValueNotifier(false);
  final ValueNotifier<bool> kindCommitment = ValueNotifier(false);
  final ValueNotifier<bool> thankfulCommitment = ValueNotifier(false);
  final ValueNotifier<bool> respectfulCommitment = ValueNotifier(false);

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CelperCommitmentScreenModel());
  }

  @override
  void dispose() {
    // ValueNotifier 해제
    warmCommitment.dispose();
    honestCommitment.dispose();
    kindCommitment.dispose();
    thankfulCommitment.dispose();
    respectfulCommitment.dispose();

    _model.maybeDispose();

    super.dispose();
  }

  Widget buildBody(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              // Row(
              //   mainAxisSize: MainAxisSize.max,
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     FlutterFlowIconButton(
              //       buttonSize: 40.0,
              //       icon: Icon(
              //         Icons.arrow_back_ios,
              //         color: FlutterFlowTheme.of(context).info,
              //         size: 24.0,
              //       ),
              //       onPressed: () {
              //         print('IconButton pressed ...');
              //       },
              //     ),
              //     FlutterFlowIconButton(
              //       buttonSize: 40.0,
              //       icon: Icon(
              //         Icons.close,
              //         color: FlutterFlowTheme.of(context).info,
              //         size: 24.0,
              //       ),
              //       onPressed: () {
              //         print('IconButton pressed ...');
              //       },
              //     ),
              //   ],
              // ),
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    '셀퍼 서약',
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          fontFamily: 'Inter Tight',
                          color: FlutterFlowTheme.of(context).info,
                          letterSpacing: 0.0,
                        ),
                  ),
                  Text(
                    '따뜻한 셀핑 문화를 이루기 위한 서약서입니다.\n동의하시고 감사 포인트를 받아가세요~!',
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Inter',
                          color: FlutterFlowTheme.of(context).info,
                          letterSpacing: 0.0,
                        ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  buildCommitmentRow(
                    context,
                    '나는 마음이 따뜻한 셀퍼가 되겠습니다.',
                    isChecked: warmCommitment,
                  ),
                  buildCommitmentRow(context, '나는 정직한 셀핑을 하겠습니다.',
                      isChecked: honestCommitment),
                  buildCommitmentRow(context, '나는 친절한 셀핑을 하겠습니다.',
                      isChecked: kindCommitment),
                  buildCommitmentRow(context, '나는 셀핑을 받을 때 감사함을 표하겠습니다.',
                      isChecked: thankfulCommitment),
                  buildCommitmentRow(context, '나는 다른 셀퍼들을 존중하겠습니다.',
                      isChecked: respectfulCommitment),
                ].divide(SizedBox(height: 24.0)),
              ),
            ].divide(SizedBox(height: 24.0)),
          ),
          FFButtonWidget(
            onPressed: () {
              if (warmCommitment.value &&
                  honestCommitment.value &&
                  kindCommitment.value &&
                  thankfulCommitment.value &&
                  respectfulCommitment.value) {
                NextScreen.iOS(context, ProfileSetupScreenWidget());
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('모든 항목에 동의해주세요.'),
                  ),
                );
              }
            },
            text: '5 CELPY 받고 다음단계로 이동',
            options: FFButtonOptions(
              width: double.infinity,
              height: 56.0,
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              color: FlutterFlowTheme.of(context).accent1,
              textStyle: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Inter Tight',
                    color: FlutterFlowTheme.of(context).info,
                    letterSpacing: 0.0,
                  ),
              elevation: 0.0,
              borderRadius: BorderRadius.circular(30.0),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCommitmentRow(BuildContext context, String text,
      {required ValueNotifier<bool> isChecked}) {
    return ValueListenableBuilder<bool>(
      valueListenable: isChecked,
      builder: (context, value, _) {
        return GestureDetector(
          onTap: () => isChecked.value = !value,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(
                value ? Icons.check_circle : Icons.radio_button_unchecked,
                color: FlutterFlowTheme.of(context).info,
                size: 24.0,
              ),
              Text(
                text,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Inter',
                      color: FlutterFlowTheme.of(context).info,
                      letterSpacing: 0.0,
                    ),
              ),
            ].divide(SizedBox(width: 12.0)),
          ),
        );
      },
    );
  }
  // Widget buildCommitmentRow(BuildContext context, String text) {
  //   return Row(
  //     mainAxisSize: MainAxisSize.max,
  //     children: [
  //       Icon(
  //         Icons.check_circle_outline,
  //         color: FlutterFlowTheme.of(context).info,
  //         size: 24.0,
  //       ),
  //       Text(
  //         text,
  //         style: FlutterFlowTheme.of(context).bodyMedium.override(
  //               fontFamily: 'Inter',
  //               color: FlutterFlowTheme.of(context).info,
  //               letterSpacing: 0.0,
  //             ),
  //       ),
  //     ].divide(SizedBox(width: 12.0)),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primary,
        // title: Text('셀퍼 서약'),
        leading: IconButton(
          color: FlutterFlowTheme.of(context).info,
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            print('IconButton pressed ...');
          },
        ),
        actions: [
          IconButton(
            color: FlutterFlowTheme.of(context).info,
            icon: Icon(Icons.close),
            onPressed: () {
              print('IconButton pressed ...');
            },
          ),
        ],
      ),
      backgroundColor: FlutterFlowTheme.of(context).primary,
      body: buildBody(context),
      // Padding(
      //   padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      //   child: Column(
      //     mainAxisSize: MainAxisSize.max,
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //       Column(
      //         mainAxisSize: MainAxisSize.max,
      //         children: [
      //           Row(
      //             mainAxisSize: MainAxisSize.max,
      //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //             children: [
      //               FlutterFlowIconButton(
      //                 buttonSize: 40.0,
      //                 icon: Icon(
      //                   Icons.arrow_back_ios,
      //                   color: FlutterFlowTheme.of(context).info,
      //                   size: 24.0,
      //                 ),
      //                 onPressed: () {
      //                   print('IconButton pressed ...');
      //                 },
      //               ),
      //               FlutterFlowIconButton(
      //                 buttonSize: 40.0,
      //                 icon: Icon(
      //                   Icons.close,
      //                   color: FlutterFlowTheme.of(context).info,
      //                   size: 24.0,
      //                 ),
      //                 onPressed: () {
      //                   print('IconButton pressed ...');
      //                 },
      //               ),
      //             ],
      //           ),
      //           Column(
      //             mainAxisSize: MainAxisSize.max,
      //             children: [
      //               Text(
      //                 '셀퍼 서약',
      //                 textAlign: TextAlign.center,
      //                 style:
      //                     FlutterFlowTheme.of(context).headlineMedium.override(
      //                           fontFamily: 'Inter Tight',
      //                           color: FlutterFlowTheme.of(context).info,
      //                           letterSpacing: 0.0,
      //                         ),
      //               ),
      //               Text(
      //                 '따뜻한 셀핑 문화를 이루기 위한 서약서입니다.\n동의하시고 감사 포인트를 받아가세요~!',
      //                 textAlign: TextAlign.center,
      //                 style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                       fontFamily: 'Inter',
      //                       color: FlutterFlowTheme.of(context).info,
      //                       letterSpacing: 0.0,
      //                     ),
      //               ),
      //             ].divide(SizedBox(height: 16.0)),
      //           ),
      //           Column(
      //             mainAxisSize: MainAxisSize.max,
      //             children: [
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 children: [
      //                   Icon(
      //                     Icons.check_circle_outline,
      //                     color: FlutterFlowTheme.of(context).info,
      //                     size: 24.0,
      //                   ),
      //                   Text(
      //                     '나는 마음이 따뜻한 셀퍼가 되겠습니다.',
      //                     style:
      //                         FlutterFlowTheme.of(context).bodyMedium.override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context).info,
      //                               letterSpacing: 0.0,
      //                             ),
      //                   ),
      //                 ].divide(SizedBox(width: 12.0)),
      //               ),
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 children: [
      //                   Icon(
      //                     Icons.check_circle_outline,
      //                     color: FlutterFlowTheme.of(context).info,
      //                     size: 24.0,
      //                   ),
      //                   Text(
      //                     '나는 정직한 셀핑을 하겠습니다.',
      //                     style:
      //                         FlutterFlowTheme.of(context).bodyMedium.override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context).info,
      //                               letterSpacing: 0.0,
      //                             ),
      //                   ),
      //                 ].divide(SizedBox(width: 12.0)),
      //               ),
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 children: [
      //                   Icon(
      //                     Icons.check_circle_outline,
      //                     color: FlutterFlowTheme.of(context).info,
      //                     size: 24.0,
      //                   ),
      //                   Text(
      //                     '나는 친절한 셀핑을 하겠습니다.',
      //                     style:
      //                         FlutterFlowTheme.of(context).bodyMedium.override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context).info,
      //                               letterSpacing: 0.0,
      //                             ),
      //                   ),
      //                 ].divide(SizedBox(width: 12.0)),
      //               ),
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 children: [
      //                   Icon(
      //                     Icons.check_circle_outline,
      //                     color: FlutterFlowTheme.of(context).info,
      //                     size: 24.0,
      //                   ),
      //                   Text(
      //                     '나는 셀핑을 받을 때 감사함을 표하겠습니다.',
      //                     style:
      //                         FlutterFlowTheme.of(context).bodyMedium.override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context).info,
      //                               letterSpacing: 0.0,
      //                             ),
      //                   ),
      //                 ].divide(SizedBox(width: 12.0)),
      //               ),
      //               Row(
      //                 mainAxisSize: MainAxisSize.max,
      //                 children: [
      //                   Icon(
      //                     Icons.check_circle_outline,
      //                     color: FlutterFlowTheme.of(context).info,
      //                     size: 24.0,
      //                   ),
      //                   Text(
      //                     '나는 다른 셀퍼들을 존중하겠습니다.',
      //                     style:
      //                         FlutterFlowTheme.of(context).bodyMedium.override(
      //                               fontFamily: 'Inter',
      //                               color: FlutterFlowTheme.of(context).info,
      //                               letterSpacing: 0.0,
      //                             ),
      //                   ),
      //                 ].divide(SizedBox(width: 12.0)),
      //               ),
      //             ].divide(SizedBox(height: 24.0)),
      //           ),
      //         ].divide(SizedBox(height: 24.0)),
      //       ),
      //       FFButtonWidget(
      //         onPressed: () {
      //           NextScreen.iOS(context, ProfileSetupScreenWidget());
      //           // print('Button pressed ...');
      //         },
      //         text: '5 CELPY 받고 다음단계로 이동',
      //         options: FFButtonOptions(
      //           width: double.infinity,
      //           height: 56.0,
      //           padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //           iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //           color: FlutterFlowTheme.of(context).accent1,
      //           textStyle: FlutterFlowTheme.of(context).titleMedium.override(
      //                 fontFamily: 'Inter Tight',
      //                 color: FlutterFlowTheme.of(context).info,
      //                 letterSpacing: 0.0,
      //               ),
      //           elevation: 0.0,
      //           borderRadius: BorderRadius.circular(30.0),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
