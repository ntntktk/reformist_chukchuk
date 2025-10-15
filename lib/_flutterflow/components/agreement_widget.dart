import 'package:lms_app/_flutterflow/components/createprofilescreen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'agreement_model.dart';
export 'agreement_model.dart';

class AgreementWidget extends StatefulWidget {
  /// agreement
  const AgreementWidget({super.key});

  @override
  State<AgreementWidget> createState() => _AgreementWidgetState();
}

class _AgreementWidgetState extends State<AgreementWidget> {
  late AgreementModel _model;

  bool allChecked = false;
  bool serviceAgreement = false;
  bool privacyPolicy = false;
  bool locationSharing = false;
  bool adEmails = false;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AgreementModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  void toggleAll(bool value) {
    setState(() {
      allChecked = value;
      serviceAgreement = value;
      privacyPolicy = value;
      locationSharing = value;
      adEmails = value; // Optional agreement included
    });
  }

  bool get isStartButtonEnabled {
    return serviceAgreement && privacyPolicy && locationSharing;
  }

  Widget buildBody(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            buildCloseButton(context),
            buildAgreementSection(context),
            buildStartButton(context),
          ].divide(SizedBox(height: 24.0)),
        ),
      ),
    );
  }

  Widget buildCloseButton(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.close_rounded,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 24.0,
            ),
            onPressed: () {
              print('IconButton pressed ...');
            },
          ),
        ],
      ),
    );
  }

  Widget buildAgreementSection(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          buildAgreementHeader(context),
          buildAgreementItems(context),
        ].divide(SizedBox(height: 16.0)),
      ),
    );
  }

  Widget buildAgreementHeader(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
          child: Text(
            '약관동의',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Inter Tight',
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
          child: Text(
            '필수 약관에 모두 동의하셔야 가입버튼이 활성화 됩니다.',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Inter',
                  color: FlutterFlowTheme.of(context).secondaryText,
                  letterSpacing: 0.0,
                ),
          ),
        ),
      ],
    );
  }

  Widget buildAgreementItems(BuildContext context) {
    return Container(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          buildAgreementRow(
            context,
            '전체동의',
            value: allChecked,
            onChanged: (value) => toggleAll(value!),
          ),
          buildAgreementRow(
            context,
            '서비스 이용 약관 동의',
            value: serviceAgreement,
            onChanged: (value) => setState(() => serviceAgreement = value!),
            isRequired: true,
          ),
          buildAgreementRow(
            context,
            '개인정보처리방침 약관 동의',
            value: privacyPolicy,
            onChanged: (value) => setState(() => privacyPolicy = value!),
            isRequired: true,
          ),
          buildAgreementRow(
            context,
            '위치정보공유 약관 동의',
            value: locationSharing,
            onChanged: (value) => setState(() => locationSharing = value!),
            isRequired: true,
          ),
          buildAgreementRow(
            context,
            '광고메일 수신여부',
            value: adEmails,
            onChanged: (value) => setState(() => adEmails = value!),
          ),
        ].divide(SizedBox(height: 20.0)),
      ),
    );
  }

  // Widget buildAgreementItems(BuildContext context) {
  //   return Container(
  //     child: Column(
  //       mainAxisSize: MainAxisSize.max,
  //       children: [
  //         buildAgreementRow(context, '전체동의', isRequired: false),
  //         buildAgreementRow(context, '서비스 이용 약관 동의', isRequired: true),
  //         buildAgreementRow(context, '개인정보처리방침 약관 동의', isRequired: true),
  //         buildAgreementRow(context, '위치정보공유 약관 동의', isRequired: true),
  //         buildAgreementRow(context, '광고메일 수신여부', isRequired: false),
  //       ].divide(SizedBox(height: 20.0)),
  //     ),
  //   );
  // }
  Widget buildAgreementRow(
    BuildContext context,
    String title, {
    required bool value,
    required ValueChanged<bool?> onChanged,
    bool isRequired = false,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
        ),
        Expanded(
          child: Text(
            title,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Inter',
                  letterSpacing: 0.0,
                ),
          ),
        ),
        Text(
          isRequired ? '(필수)' : '(선택)',
          style: FlutterFlowTheme.of(context).bodySmall.override(
                fontFamily: 'Inter',
                color: isRequired
                    ? FlutterFlowTheme.of(context).error
                    : FlutterFlowTheme.of(context).secondaryText,
                letterSpacing: 0.0,
              ),
        ),
        if (isRequired)
          Text(
            '약관보기',
            style: FlutterFlowTheme.of(context).bodySmall.override(
                  fontFamily: 'Inter',
                  color: FlutterFlowTheme.of(context).primary,
                  letterSpacing: 0.0,
                ),
          ),
      ].divide(SizedBox(width: 12.0)),
    );
  }
  // Widget buildAgreementRow(BuildContext context, String title,
  //     {bool isRequired = false}) {
  //   return Row(
  //     mainAxisSize: MainAxisSize.max,
  //     children: [
  //       Icon(
  //         Icons.check_circle_outline,
  //         color: FlutterFlowTheme.of(context).secondaryText,
  //         size: 24.0,
  //       ),
  //       Expanded(
  //         child: Text(
  //           title,
  //           style: FlutterFlowTheme.of(context).bodyMedium.override(
  //                 fontFamily: 'Inter',
  //                 letterSpacing: 0.0,
  //               ),
  //         ),
  //       ),
  //       Text(
  //         isRequired ? '(필수)' : '(선택)',
  //         style: FlutterFlowTheme.of(context).bodySmall.override(
  //               fontFamily: 'Inter',
  //               color: isRequired
  //                   ? FlutterFlowTheme.of(context).error
  //                   : FlutterFlowTheme.of(context).secondaryText,
  //               letterSpacing: 0.0,
  //             ),
  //       ),
  //       if (isRequired)
  //         Text(
  //           '약관보기',
  //           style: FlutterFlowTheme.of(context).bodySmall.override(
  //                 fontFamily: 'Inter',
  //                 color: FlutterFlowTheme.of(context).primary,
  //                 letterSpacing: 0.0,
  //               ),
  //         ),
  //     ].divide(SizedBox(width: 12.0)),
  //   );
  // }

  Widget buildStartButton(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      child: Container(
        child: FFButtonWidget(
          onPressed: isStartButtonEnabled
              ? () {
                  NextScreen.iOS(context, CreateprofilescreenWidget());
                }
              : null, // Disable button if not validated
          text: '모두 동의하고 시작하기',
          options: FFButtonOptions(
            width: double.infinity,
            height: 56.0,
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
            iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
            color: isStartButtonEnabled
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).secondaryText,
            textStyle: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Inter Tight',
                  color: FlutterFlowTheme.of(context).info,
                  letterSpacing: 0.0,
                ),
            elevation: 0.0,
            borderRadius: BorderRadius.circular(30.0),
          ),
        ),
      ),
    );
  }

  // Widget buildStartButton(BuildContext context) {
  //   return Padding(
  //     padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
  //     child: Container(
  //       child: FFButtonWidget(
  //         onPressed: () {
  //           NextScreen.iOS(context, CreateprofilescreenWidget());
  //         },
  //         text: '모두 동의하고 시작하기',
  //         options: FFButtonOptions(
  //           width: double.infinity,
  //           height: 56.0,
  //           padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
  //           iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
  //           color: FlutterFlowTheme.of(context).primary,
  //           textStyle: FlutterFlowTheme.of(context).titleMedium.override(
  //                 fontFamily: 'Inter Tight',
  //                 color: FlutterFlowTheme.of(context).info,
  //                 letterSpacing: 0.0,
  //               ),
  //           elevation: 0.0,
  //           borderRadius: BorderRadius.circular(30.0),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buildBody(context),
      // Container(
      //   width: double.infinity,
      //   height: double.infinity,
      //   decoration: BoxDecoration(
      //     color: FlutterFlowTheme.of(context).secondaryBackground,
      //   ),
      //   child: Padding(
      //     padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
      //     child: Column(
      //       mainAxisSize: MainAxisSize.max,
      //       children: [
      //         Padding(
      //           padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      //           child: Row(
      //             mainAxisSize: MainAxisSize.max,
      //             mainAxisAlignment: MainAxisAlignment.end,
      //             children: [
      //               FlutterFlowIconButton(
      //                 buttonSize: 40.0,
      //                 icon: Icon(
      //                   Icons.close_rounded,
      //                   color: FlutterFlowTheme.of(context).secondaryText,
      //                   size: 24.0,
      //                 ),
      //                 onPressed: () {
      //                   print('IconButton pressed ...');
      //                 },
      //               ),
      //             ],
      //           ),
      //         ),
      //         Padding(
      //           padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      //           child: Column(
      //             mainAxisSize: MainAxisSize.max,
      //             children: [
      //               Padding(
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      //                 child: Text(
      //                   '약관동의',
      //                   style: FlutterFlowTheme.of(context)
      //                       .headlineMedium
      //                       .override(
      //                         fontFamily: 'Inter Tight',
      //                         letterSpacing: 0.0,
      //                         fontWeight: FontWeight.w600,
      //                       ),
      //                 ),
      //               ),
      //               Padding(
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      //                 child: Text(
      //                   '필수 약관에 모두 동의하셔야 가입버튼이 활성화 됩니다.',
      //                   style: FlutterFlowTheme.of(context).bodyMedium.override(
      //                         fontFamily: 'Inter',
      //                         color: FlutterFlowTheme.of(context).secondaryText,
      //                         letterSpacing: 0.0,
      //                       ),
      //                 ),
      //               ),
      //               Padding(
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      //                 child: Container(
      //                   child: Column(
      //                     mainAxisSize: MainAxisSize.max,
      //                     children: [
      //                       Row(
      //                         mainAxisSize: MainAxisSize.max,
      //                         children: [
      //                           Icon(
      //                             Icons.check_circle_outline,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 24.0,
      //                           ),
      //                           Text(
      //                             '전체동의',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .titleMedium
      //                                 .override(
      //                                   fontFamily: 'Inter Tight',
      //                                   letterSpacing: 0.0,
      //                                   fontWeight: FontWeight.w500,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(width: 12.0)),
      //                       ),
      //                       Row(
      //                         mainAxisSize: MainAxisSize.max,
      //                         children: [
      //                           Icon(
      //                             Icons.check_circle_outline,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 24.0,
      //                           ),
      //                           Expanded(
      //                             child: Text(
      //                               '서비스 이용 약관 동의',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                           ),
      //                           Text(
      //                             '(필수)',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color:
      //                                       FlutterFlowTheme.of(context).error,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                           Text(
      //                             '약관보기',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color: FlutterFlowTheme.of(context)
      //                                       .primary,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(width: 12.0)),
      //                       ),
      //                       Row(
      //                         mainAxisSize: MainAxisSize.max,
      //                         children: [
      //                           Icon(
      //                             Icons.check_circle_outline,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 24.0,
      //                           ),
      //                           Expanded(
      //                             child: Text(
      //                               '개인정보처리방침 약관 동의',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                           ),
      //                           Text(
      //                             '(필수)',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color:
      //                                       FlutterFlowTheme.of(context).error,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                           Text(
      //                             '약관보기',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color: FlutterFlowTheme.of(context)
      //                                       .primary,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(width: 12.0)),
      //                       ),
      //                       Row(
      //                         mainAxisSize: MainAxisSize.max,
      //                         children: [
      //                           Icon(
      //                             Icons.check_circle_outline,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 24.0,
      //                           ),
      //                           Expanded(
      //                             child: Text(
      //                               '위치정보공유 약관 동의',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                           ),
      //                           Text(
      //                             '(필수)',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color:
      //                                       FlutterFlowTheme.of(context).error,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                           Text(
      //                             '약관보기',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color: FlutterFlowTheme.of(context)
      //                                       .primary,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(width: 12.0)),
      //                       ),
      //                       Row(
      //                         mainAxisSize: MainAxisSize.max,
      //                         children: [
      //                           Icon(
      //                             Icons.check_circle_outline,
      //                             color: FlutterFlowTheme.of(context)
      //                                 .secondaryText,
      //                             size: 24.0,
      //                           ),
      //                           Expanded(
      //                             child: Text(
      //                               '광고메일 수신여부',
      //                               style: FlutterFlowTheme.of(context)
      //                                   .bodyMedium
      //                                   .override(
      //                                     fontFamily: 'Inter',
      //                                     letterSpacing: 0.0,
      //                                   ),
      //                             ),
      //                           ),
      //                           Text(
      //                             '(선택)',
      //                             style: FlutterFlowTheme.of(context)
      //                                 .bodySmall
      //                                 .override(
      //                                   fontFamily: 'Inter',
      //                                   color: FlutterFlowTheme.of(context)
      //                                       .secondaryText,
      //                                   letterSpacing: 0.0,
      //                                 ),
      //                           ),
      //                         ].divide(SizedBox(width: 12.0)),
      //                       ),
      //                     ].divide(SizedBox(height: 20.0)),
      //                   ),
      //                 ),
      //               ),
      //             ].divide(SizedBox(height: 16.0)),
      //           ),
      //         ),
      //         Padding(
      //           padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
      //           child: Container(
      //             child: FFButtonWidget(
      //               onPressed: () {
      //                 NextScreen.iOS(context, CreateprofilescreenWidget());
      //                 // print('Button pressed ...');
      //               },
      //               text: '모두 동의하고 시작하기',
      //               options: FFButtonOptions(
      //                 width: double.infinity,
      //                 height: 56.0,
      //                 padding:
      //                     EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //                 iconPadding:
      //                     EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
      //                 color: FlutterFlowTheme.of(context).primary,
      //                 textStyle:
      //                     FlutterFlowTheme.of(context).titleMedium.override(
      //                           fontFamily: 'Inter Tight',
      //                           color: FlutterFlowTheme.of(context).info,
      //                           letterSpacing: 0.0,
      //                         ),
      //                 elevation: 0.0,
      //                 borderRadius: BorderRadius.circular(30.0),
      //               ),
      //             ),
      //           ),
      //         ),
      //       ].divide(SizedBox(height: 24.0)),
      //     ),
      //   ),
      // ),
    );
  }
}
