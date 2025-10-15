import 'package:lms_app/_flutterflow/components/usersuccessscreen_widget.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:provider/provider.dart';
import 'photoprofilecreationscreen_model.dart';
export 'photoprofilecreationscreen_model.dart';

class PhotoprofilecreationscreenWidget extends StatefulWidget {
  /// photoprofilecreationscreen
  const PhotoprofilecreationscreenWidget({super.key});

  @override
  State<PhotoprofilecreationscreenWidget> createState() =>
      _PhotoprofilecreationscreenWidgetState();
}

class _PhotoprofilecreationscreenWidgetState
    extends State<PhotoprofilecreationscreenWidget> {
  late PhotoprofilecreationscreenModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PhotoprofilecreationscreenModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  Icons.arrow_back_ios,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                Icon(
                  Icons.close,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '프로필 설정',
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                fontFamily: 'Inter Tight',
                                letterSpacing: 0.0,
                              ),
                    ),
                    Text(
                      '가입 후 마이페이지에서 수정이 가능합니다.',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Inter',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(height: 16.0)),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 120.0,
                          height: 120.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).accent1,
                            shape: BoxShape.circle,
                          ),
                          child: Image.network(
                            'https://images.unsplash.com/photo-1531094439740-f08f80c93e95?w=120&h=120',
                            width: 120.0,
                            height: 120.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '프로필 사진 변경',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Inter',
                            color: FlutterFlowTheme.of(context).primary,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(height: 24.0)),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...[
                        'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                        'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                        'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                        'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                        'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                        'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      ].map((url) => buildAvatar(
                            FlutterFlowTheme.of(context).accent1,
                            url,
                          )),
                      // buildAvatar(
                      //   FlutterFlowTheme.of(context).accent1,
                      //   'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      // ),
                      // Container(
                      //   width: 60.0,
                      //   height: 60.0,
                      //   decoration: BoxDecoration(
                      //     color: FlutterFlowTheme.of(context).accent1,
                      //     shape: BoxShape.circle,
                      //   ),
                      //   child: Image.network(
                      //     'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      //     // '',
                      //     width: 60.0,
                      //     height: 60.0,
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                      // Container(
                      //   width: 60.0,
                      //   height: 60.0,
                      //   decoration: BoxDecoration(
                      //     color: FlutterFlowTheme.of(context).accent2,
                      //     shape: BoxShape.circle,
                      //   ),
                      //   child: Image.network(
                      //     'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      //     // '',
                      //     width: 60.0,
                      //     height: 60.0,
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                      // Container(
                      //   width: 60.0,
                      //   height: 60.0,
                      //   decoration: BoxDecoration(
                      //     color: FlutterFlowTheme.of(context).accent3,
                      //     shape: BoxShape.circle,
                      //   ),
                      //   child: Image.network(
                      //     'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      //     // '',
                      //     width: 60.0,
                      //     height: 60.0,
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                      // Container(
                      //   width: 60.0,
                      //   height: 60.0,
                      //   decoration: BoxDecoration(
                      //     color: FlutterFlowTheme.of(context).accent4,
                      //     shape: BoxShape.circle,
                      //   ),
                      //   child: Image.network(
                      //     'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      //     // '',
                      //     width: 60.0,
                      //     height: 60.0,
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                      // Container(
                      //   width: 60.0,
                      //   height: 60.0,
                      //   decoration: BoxDecoration(
                      //     color: FlutterFlowTheme.of(context).accent1,
                      //     shape: BoxShape.circle,
                      //   ),
                      //   child: Image.network(
                      //     'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      //     // '',
                      //     width: 60.0,
                      //     height: 60.0,
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                      // Container(
                      //   width: 60.0,
                      //   height: 60.0,
                      //   decoration: BoxDecoration(
                      //     color: FlutterFlowTheme.of(context).accent2,
                      //     shape: BoxShape.circle,
                      //   ),
                      //   child: Image.network(
                      //     'https://image.lexica.art/full_webp/03ca50ad-21c8-4d35-8071-68a96870bc32',
                      //     // '',
                      //     width: 60.0,
                      //     height: 60.0,
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                    ].divide(
                      SizedBox(width: 16.0),
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          '닉네임 입력',
                          style:
                              FlutterFlowTheme.of(context).bodyLarge.override(
                                    fontFamily: 'Inter',
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        Text(
                          '(필수)',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Inter',
                                    color: FlutterFlowTheme.of(context).error,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                    Text(
                      '4~13자 이내의 한글, 영문 대소문자, 숫자, 특수기호(_) 가능',
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily: 'Inter',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                          ),
                    ),
                    Container(
                      width: double.infinity,
                      child: TextFormField(
                        controller: _model.textController,
                        focusNode: _model.textFieldFocusNode,
                        autofocus: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          hintText: '예) celping_admin',
                          hintStyle: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'Inter',
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                              ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).alternate,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: FlutterFlowTheme.of(context).accent4,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Inter',
                              letterSpacing: 0.0,
                            ),
                        validator:
                            _model.textControllerValidator.asValidator(context),
                      ),
                    ),
                    Text(
                      '사용하실 수 없는 닉네임입니다. 다시입력해주세요',
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily: 'Inter',
                            color: FlutterFlowTheme.of(context).error,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(height: 8.0)),
                ),
              ].divide(SizedBox(height: 32.0)),
            ),
            FFButtonWidget(
              onPressed: () {
                NextScreen.iOS(context, UsersuccessscreenWidget());
                // print('Button pressed ...');
              },
              text: '회원가입 완료',
              options: FFButtonOptions(
                width: double.infinity,
                height: 50.0,
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: FlutterFlowTheme.of(context).primary,
                textStyle: FlutterFlowTheme.of(context).titleMedium.override(
                      fontFamily: 'Inter Tight',
                      color: FlutterFlowTheme.of(context).info,
                      letterSpacing: 0.0,
                    ),
                elevation: 0.0,
                borderRadius: BorderRadius.circular(25.0),
              ),
            ),
          ].divide(SizedBox(height: 24.0)),
        ),
      ),
    );
  }

  Widget buildAvatar(Color accent1, String s) {
    return Container(
      width: 60.0,
      height: 60.0,
      decoration: BoxDecoration(
        color: accent1,
        shape: BoxShape.circle,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30.0),
        child: Image.network(
          s,
          width: 60.0,
          height: 60.0,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
