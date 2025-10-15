import 'package:lms_app/_flutterflow/components/interest_selection_screen_widget.dart';
import 'package:lms_app/_flutterflow/components/onboardingscreen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'usersuccessscreen_model.dart';
export 'usersuccessscreen_model.dart';

class UsersuccessscreenWidget extends StatefulWidget {
  /// usersuccessscreen
  const UsersuccessscreenWidget({super.key});

  @override
  State<UsersuccessscreenWidget> createState() =>
      _UsersuccessscreenWidgetState();
}

class _UsersuccessscreenWidgetState extends State<UsersuccessscreenWidget> {
  late UsersuccessscreenModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UsersuccessscreenModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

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
      //     padding: EdgeInsets.all(16.0),
      //     child: Column(
      //       mainAxisSize: MainAxisSize.max,
      //       mainAxisAlignment: MainAxisAlignment.end,
      //       children: [
      //         Container(
      //           width: double.infinity,
      //           decoration: BoxDecoration(
      //             color: FlutterFlowTheme.of(context).secondaryBackground,
      //             borderRadius: BorderRadius.only(
      //               bottomLeft: Radius.circular(0.0),
      //               bottomRight: Radius.circular(0.0),
      //               topLeft: Radius.circular(24.0),
      //               topRight: Radius.circular(24.0),
      //             ),
      //           ),
      //           child: Padding(
      //             padding:
      //                 EdgeInsetsDirectional.fromSTEB(32.0, 24.0, 32.0, 24.0),
      //             child: Column(
      //               mainAxisSize: MainAxisSize.max,
      //               children: [
      //                 Text(
      //                   '셀핑회원이 되신 것을 축하합니다!',
      //                   textAlign: TextAlign.center,
      //                   style:
      //                       FlutterFlowTheme.of(context).headlineSmall.override(
      //                             fontFamily: 'Inter Tight',
      //                             letterSpacing: 0.0,
      //                           ),
      //                 ),
      //                 FFButtonWidget(
      //                   onPressed: () {
      //                     NextScreen.iOS(
      //                       context,
      //                       InterestSelectionScreenWidget(),
      //                       // OnboardingscreenWidget(),
      //                     );
      //                     // print('Button pressed ...');
      //                   },
      //                   text: '시작하기',
      //                   options: FFButtonOptions(
      //                     width: double.infinity,
      //                     height: 56.0,
      //                     padding: EdgeInsetsDirectional.fromSTEB(
      //                         0.0, 0.0, 0.0, 0.0),
      //                     iconPadding: EdgeInsetsDirectional.fromSTEB(
      //                         0.0, 0.0, 0.0, 0.0),
      //                     color: FlutterFlowTheme.of(context).primary,
      //                     textStyle:
      //                         FlutterFlowTheme.of(context).titleMedium.override(
      //                               fontFamily: 'Inter Tight',
      //                               color: FlutterFlowTheme.of(context).info,
      //                               letterSpacing: 0.0,
      //                             ),
      //                     elevation: 0.0,
      //                     borderRadius: BorderRadius.circular(30.0),
      //                   ),
      //                 ),
      //               ].divide(SizedBox(height: 24.0)),
      //             ),
      //           ),
      //         ),
      //       ].divide(SizedBox(height: 24.0)),
      //     ),
      //   ),
      // ),
    );
  }

  Widget buildBody(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.0),
                  topRight: Radius.circular(24.0),
                ),
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '셀핑회원이 되신 것을 축하합니다!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Inter Tight',
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Replace with your navigation logic
                        NextScreen.iOS(
                          context,
                          InterestSelectionScreenWidget(),
                        );
                        // print('시작하기 button pressed');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF6F86F0), // Light purple color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        elevation: 0.0,
                      ),
                      child: const Text(
                        '시작하기',
                        style: TextStyle(
                          fontFamily: 'Inter Tight',
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
