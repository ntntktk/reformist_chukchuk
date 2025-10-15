import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';

import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_choice_chips.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'docs_create_model.dart';
export 'docs_create_model.dart';

import 'package:flutter/material.dart';
import 'docs_create_model.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_choice_chips.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/form_field_controller.dart';

class DocsCreateWidget extends StatefulWidget {
  const DocsCreateWidget({super.key});

  @override
  State<DocsCreateWidget> createState() => _DocsCreateWidgetState();
}

class _DocsCreateWidgetState extends State<DocsCreateWidget> {
  late DocsCreateModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DocsCreateModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: buildBody(),
      ),
    );
  }

  Widget buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        buildHeaderSection(),
        buildTemplateSelectionSection(),
        buildCategorySelectionSection(),
        buildRegionSelectionSection(),
        buildDetailsInputSection(),
        buildEstimatedTimeSection(),
        buildSupportTypeSection(),
        buildSubmitButton(),
      ].divide(const SizedBox(height: 24.0)),
    );
  }

  Widget buildSubmitButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () {
          print('등록 완료 button pressed');
          // Add your submission logic here
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(
              0xFF6C7DFF), // Button background color (matches the design)
          foregroundColor: Colors.white, // Text color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0), // Rounded corners
          ),
          minimumSize: const Size.fromHeight(50.0), // Button height
        ),
        child: Text(
          '등록 완료',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Inter Tight',
                fontWeight: FontWeight.bold, // Bold text for emphasis
                fontSize: 16.0, // Font size to match design
                color: Colors.white, // Text color
              ),
        ),
      ),
    );
  }

  Widget categoryDropDown(String text) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        filled: true,
        fillColor: FlutterFlowTheme.of(context).primaryBackground,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24.0),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
      ),
      value: null, // Initial value
      hint: Text(
        text,
        style: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'Inter',
              color: FlutterFlowTheme.of(context).secondaryText,
            ),
      ),
      onChanged: (value) {
        print('$text selected: $value');
      },
      items: ['Option 1', 'Option 2', 'Option 3']
          .map((option) => DropdownMenuItem(
                value: option,
                child: Text(option),
              ))
          .toList(),
    );
  }

  Widget buildRegionSelectionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '지역선택',
          style: FlutterFlowTheme.of(context).titleMedium.override(
                fontFamily: 'Inter Tight',
              ),
        ),
        Row(
          children: [
            Expanded(
              child: categoryDropDown('서울시'),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: categoryDropDown('구로구'),
            ),
          ],
        ),
      ].divide(const SizedBox(height: 16.0)),
    );
  }

  Widget buildDetailsInputSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '요청서 상세내용 작성',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Inter Tight',
                  ),
            ),
            const SizedBox(width: 8.0),
            Text(
              '(필수)',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).error,
                  ),
            ),
          ],
        ),
        TextFormField(
          controller: _model.textController1,
          focusNode: _model.textFieldFocusNode1,
          decoration: InputDecoration(
            hintText: '제목을 입력하세요',
            hintStyle: FlutterFlowTheme.of(context).bodyMedium,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: FlutterFlowTheme.of(context).alternate,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(24.0),
            ),
            filled: true,
            fillColor: FlutterFlowTheme.of(context).primaryBackground,
          ),
          style: FlutterFlowTheme.of(context).bodyMedium,
          validator: _model.textController1Validator.asValidator(context),
        ),
        const SizedBox(height: 16.0),
        TextFormField(
          controller: _model.textController2,
          focusNode: _model.textFieldFocusNode2,
          decoration: InputDecoration(
            hintText: '내용을 500자 이내로 입력해주세요',
            hintStyle: FlutterFlowTheme.of(context).bodyMedium,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: FlutterFlowTheme.of(context).alternate,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(24.0),
            ),
            filled: true,
            fillColor: FlutterFlowTheme.of(context).primaryBackground,
          ),
          style: FlutterFlowTheme.of(context).bodyMedium,
          maxLines: 8,
          minLines: 4,
          validator: _model.textController2Validator.asValidator(context),
        ),
      ].divide(const SizedBox(height: 16.0)),
    );
  }

  Widget buildEstimatedTimeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '예상 셀핑 시간',
          style: FlutterFlowTheme.of(context).titleMedium.override(
                fontFamily: 'Inter Tight',
                fontSize: 16.0, // Adjust font size to match the design
                fontWeight: FontWeight.bold, // Emphasize the title
              ),
        ),
        const SizedBox(
            height: 12.0), // Space between the title and the dropdown
        GestureDetector(
          onTap: () {
            print('Estimated time dropdown pressed');
            // Implement the dropdown selection or modal sheet logic here
          },
          child: Container(
            height: 50.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).primaryBackground,
              borderRadius: BorderRadius.circular(24.0),
              border: Border.all(
                color: FlutterFlowTheme.of(context).alternate,
                width: 1.0,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '30분 정도', // Default value
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Inter',
                          fontSize: 14.0, // Match the placeholder size
                          color: FlutterFlowTheme.of(context).secondaryText,
                        ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: FlutterFlowTheme.of(context).secondaryText,
                    size: 24.0,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Widget buildEstimatedTimeSection() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         '예상 셀핑 시간',
  //         style: FlutterFlowTheme.of(context).titleMedium.override(
  //               fontFamily: 'Inter Tight',
  //             ),
  //       ),
  //       Container(
  //         height: 50.0,
  //         decoration: BoxDecoration(
  //           color: FlutterFlowTheme.of(context).primaryBackground,
  //           borderRadius: BorderRadius.circular(24.0),
  //           border: Border.all(
  //             color: FlutterFlowTheme.of(context).alternate,
  //             width: 1.0,
  //           ),
  //         ),
  //         child: Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 16.0),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Text(
  //                 '30분 정도',
  //                 style: FlutterFlowTheme.of(context).bodyMedium.override(
  //                       fontFamily: 'Inter',
  //                       color: FlutterFlowTheme.of(context).secondaryText,
  //                     ),
  //               ),
  //               Icon(
  //                 Icons.keyboard_arrow_down,
  //                 color: FlutterFlowTheme.of(context).secondaryText,
  //                 size: 24.0,
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ].divide(const SizedBox(height: 16.0)),
  //   );
  // }

  Widget buildSupportTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '셀핑 지원 방식',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Inter Tight',
                  ),
            ),
            const SizedBox(width: 8.0),
            Text(
              '추후변경가능',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).secondaryText,
                  ),
            ),
          ],
        ),
        FlutterFlowChoiceChips(
          controller: _model.choiceChipsValueController ??=
              FormFieldController<List<String>>(
            [],
          ),
          options: [
            ChipData('비디오'),
            ChipData('음성'),
            ChipData('채팅'),
          ],
          onChanged: (val) =>
              safeSetState(() => _model.choiceChipsValue = val?.firstOrNull),
          selectedChipStyle: ChipStyle(
            backgroundColor: FlutterFlowTheme.of(context).primary,
            textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Inter',
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
          ),
          unselectedChipStyle: ChipStyle(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            textStyle: FlutterFlowTheme.of(context).bodyMedium,
          ),
          chipSpacing: 12.0,
          multiselect: false,
          alignment: WrapAlignment.start,
        ),
      ].divide(const SizedBox(height: 16.0)),
    );
  }

  Widget buildHeaderSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: 16.0), // Adjust spacing if needed
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.arrow_back_ios,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            onPressed: () {
              Navigator.of(context).pop();

              // print('Back button pressed');
            },
          ),
          Expanded(
            child: Text(
              '요청서 작성',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    fontFamily: 'Inter Tight',
                    fontSize: 18.0, // Adjust font size as per design
                    fontWeight:
                        FontWeight.bold, // Ensure bold style for emphasis
                  ),
            ),
          ),
          FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.home,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            onPressed: () {
              print('Home button pressed');
            },
          ),
        ],
      ),
    );
  }

  // Widget buildHeaderSection() {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       FlutterFlowIconButton(
  //         buttonSize: 40.0,
  //         icon: Icon(
  //           Icons.arrow_back_ios,
  //           color: FlutterFlowTheme.of(context).primaryText,
  //           size: 24.0,
  //         ),
  //         onPressed: () {
  //           print('Back button pressed');
  //         },
  //       ),
  //       Text(
  //         '요청서 작성',
  //         style: FlutterFlowTheme.of(context).headlineSmall.override(
  //               fontFamily: 'Inter Tight',
  //             ),
  //       ),
  //       FlutterFlowIconButton(
  //         buttonSize: 40.0,
  //         icon: Icon(
  //           Icons.home,
  //           color: FlutterFlowTheme.of(context).primaryText,
  //           size: 24.0,
  //         ),
  //         onPressed: () {
  //           print('Home button pressed');
  //         },
  //       ),
  //     ],
  //   );
  // }
  Widget buildTemplateSelectionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '요청서 템플릿 선택',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Inter Tight',
                    fontWeight: FontWeight.bold, // Emphasize the title
                  ),
            ),
            const SizedBox(width: 8.0),
            Text(
              '직접만든 요청서 템플릿으로 편하게 작성하세요',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).secondaryText,
                    fontSize: 12.0, // Adjust to make it subtle
                  ),
            ),
          ],
        ),
        const SizedBox(height: 12.0), // Spacing between title and input
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 14.0,
                  ),
                  filled: true,
                  fillColor: FlutterFlowTheme.of(context).primaryBackground,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0),
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0),
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).primary,
                      width: 1.0,
                    ),
                  ),
                ),
                hint: Text(
                  '요청서 선택',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Inter',
                        color: FlutterFlowTheme.of(context).secondaryText,
                      ),
                ),
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
                items: ['템플릿 1', '템플릿 2', '템플릿 3'] // Sample dropdown options
                    .map((template) => DropdownMenuItem<String>(
                          value: template,
                          child: Text(template),
                        ))
                    .toList(),
                onChanged: (value) {
                  print('Selected template: $value');
                },
              ),
            ),
            const SizedBox(width: 12.0), // Spacing between dropdown and button
            FlutterFlowIconButton(
              borderRadius: 25.0,
              buttonSize: 50.0,
              fillColor: FlutterFlowTheme.of(context).primary,
              icon: Icon(
                Icons.add,
                color: FlutterFlowTheme.of(context).secondaryBackground,
                size: 24.0,
              ),
              onPressed: () {
                print('Add template button pressed');
              },
            ),
          ],
        ),
      ],
    );
  }

  // Widget buildTemplateSelectionSection() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         children: [
  //           Text(
  //             '요청서 템플릿 선택',
  //             style: FlutterFlowTheme.of(context).titleMedium.override(
  //                   fontFamily: 'Inter Tight',
  //                 ),
  //           ),
  //           const SizedBox(width: 8.0),
  //           Text(
  //             '직접만든 요청서 템플릿으로 편하게 작성하세요',
  //             style: FlutterFlowTheme.of(context).bodySmall.override(
  //                   fontFamily: 'Inter',
  //                   color: FlutterFlowTheme.of(context).secondaryText,
  //                 ),
  //           ),
  //         ],
  //       ),
  //       Row(
  //         children: [
  //           Expanded(
  //             child: Container(
  //               height: 50.0,
  //               decoration: BoxDecoration(
  //                 color: FlutterFlowTheme.of(context).primaryBackground,
  //                 borderRadius: BorderRadius.circular(24.0),
  //                 border: Border.all(
  //                   color: FlutterFlowTheme.of(context).alternate,
  //                   width: 1.0,
  //                 ),
  //               ),
  //               child: Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     Text(
  //                       '요청서 선택',
  //                       style: FlutterFlowTheme.of(context).bodyMedium.override(
  //                             fontFamily: 'Inter',
  //                             color: FlutterFlowTheme.of(context).secondaryText,
  //                           ),
  //                     ),
  //                     Icon(
  //                       Icons.keyboard_arrow_down,
  //                       color: FlutterFlowTheme.of(context).secondaryText,
  //                       size: 24.0,
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ),
  //           const SizedBox(width: 12.0),
  //           FlutterFlowIconButton(
  //             borderRadius: 25.0,
  //             buttonSize: 50.0,
  //             fillColor: FlutterFlowTheme.of(context).primary,
  //             icon: Icon(
  //               Icons.add,
  //               color: FlutterFlowTheme.of(context).secondaryBackground,
  //               size: 24.0,
  //             ),
  //             onPressed: () {
  //               print('Add template button pressed');
  //             },
  //           ),
  //         ],
  //       ),
  //     ].divide(const SizedBox(height: 8.0)),
  //   );
  // }

  Widget buildCategorySelectionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '카테고리 선택',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Inter Tight',
                  ),
            ),
            const SizedBox(width: 8.0),
            Text(
              '(필수)',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).error,
                  ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: categoryDropDown('카테고리 1'),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: categoryDropDown('카테고리 2'),
            ),
          ],
        ),
      ].divide(const SizedBox(height: 16.0)),
    );
  }

  // Widget categoryDropDown(String text) {
  //   return Container(
  //     height: 50.0,
  //     decoration: BoxDecoration(
  //       color: FlutterFlowTheme.of(context).primaryBackground,
  //       borderRadius: BorderRadius.circular(24.0),
  //       border: Border.all(
  //         color: FlutterFlowTheme.of(context).alternate,
  //         width: 1.0,
  //       ),
  //     ),
  //     child: Padding(
  //       padding: const EdgeInsets.symmetric(horizontal: 16.0),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Text(
  //             text,
  //             style: FlutterFlowTheme.of(context).bodyMedium.override(
  //                   fontFamily: 'Inter',
  //                   color: FlutterFlowTheme.of(context).secondaryText,
  //                 ),
  //           ),
  //           Icon(
  //             Icons.keyboard_arrow_down,
  //             color: FlutterFlowTheme.of(context).secondaryText,
  //             size: 24.0,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}

// class DocsCreateWidget extends StatefulWidget {
//   /// DocsCreate
//   const DocsCreateWidget({super.key});

//   @override
//   State<DocsCreateWidget> createState() => _DocsCreateWidgetState();
// }

// class _DocsCreateWidgetState extends State<DocsCreateWidget> {
//   late DocsCreateModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => DocsCreateModel());

//     _model.textController1 ??= TextEditingController();
//     _model.textFieldFocusNode1 ??= FocusNode();

//     _model.textController2 ??= TextEditingController();
//     _model.textFieldFocusNode2 ??= FocusNode();
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.max,
//           children: [
//             Row(
//               mainAxisSize: MainAxisSize.max,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 FlutterFlowIconButton(
//                   buttonSize: 40.0,
//                   icon: Icon(
//                     Icons.arrow_back_ios,
//                     color: FlutterFlowTheme.of(context).primaryText,
//                     size: 24.0,
//                   ),
//                   onPressed: () {
//                     print('IconButton pressed ...');
//                   },
//                 ),
//                 Text(
//                   '요청서 작성',
//                   style: FlutterFlowTheme.of(context).headlineSmall.override(
//                         fontFamily: 'Inter Tight',
//                         letterSpacing: 0.0,
//                       ),
//                 ),
//                 FlutterFlowIconButton(
//                   buttonSize: 40.0,
//                   icon: Icon(
//                     Icons.home,
//                     color: FlutterFlowTheme.of(context).primaryText,
//                     size: 24.0,
//                   ),
//                   onPressed: () {
//                     print('IconButton pressed ...');
//                   },
//                 ),
//               ],
//             ),
//             Column(
//               mainAxisSize: MainAxisSize.max,
//               children: [
//                 Column(
//                   mainAxisSize: MainAxisSize.max,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Text(
//                           '요청서 템플릿 선택',
//                           style:
//                               FlutterFlowTheme.of(context).titleMedium.override(
//                                     fontFamily: 'Inter Tight',
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '직접만든 요청서 템플릿으로 편하게 작성하세요',
//                           style: FlutterFlowTheme.of(context)
//                               .bodySmall
//                               .override(
//                                 fontFamily: 'Inter',
//                                 color:
//                                     FlutterFlowTheme.of(context).secondaryText,
//                                 letterSpacing: 0.0,
//                               ),
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 50.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context)
//                                   .primaryBackground,
//                               borderRadius: BorderRadius.circular(24.0),
//                               border: Border.all(
//                                 color: FlutterFlowTheme.of(context).alternate,
//                                 width: 1.0,
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   0.0, 16.0, 0.0, 16.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     '요청서 선택',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryText,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Icon(
//                                     Icons.keyboard_arrow_down,
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryText,
//                                     size: 24.0,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         FlutterFlowIconButton(
//                           borderRadius: 25.0,
//                           buttonSize: 50.0,
//                           fillColor: FlutterFlowTheme.of(context).primary,
//                           icon: Icon(
//                             Icons.add,
//                             color: FlutterFlowTheme.of(context)
//                                 .secondaryBackground,
//                             size: 24.0,
//                           ),
//                           onPressed: () {
//                             print('IconButton pressed ...');
//                           },
//                         ),
//                       ].divide(SizedBox(width: 12.0)),
//                     ),
//                   ].divide(SizedBox(height: 8.0)),
//                 ),
//                 Column(
//                   mainAxisSize: MainAxisSize.max,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Text(
//                           '카테고리 선택',
//                           style:
//                               FlutterFlowTheme.of(context).titleMedium.override(
//                                     fontFamily: 'Inter Tight',
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '(필수)',
//                           style:
//                               FlutterFlowTheme.of(context).bodySmall.override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).error,
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 50.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context)
//                                   .primaryBackground,
//                               borderRadius: BorderRadius.circular(24.0),
//                               border: Border.all(
//                                 color: FlutterFlowTheme.of(context).alternate,
//                                 width: 1.0,
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   0.0, 16.0, 0.0, 16.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     '카테고리 1',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryText,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Icon(
//                                     Icons.keyboard_arrow_down,
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryText,
//                                     size: 24.0,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: Container(
//                             height: 50.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context)
//                                   .primaryBackground,
//                               borderRadius: BorderRadius.circular(24.0),
//                               border: Border.all(
//                                 color: FlutterFlowTheme.of(context).alternate,
//                                 width: 1.0,
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   0.0, 16.0, 0.0, 16.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     '카테고리 2',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryText,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Icon(
//                                     Icons.keyboard_arrow_down,
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryText,
//                                     size: 24.0,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ].divide(SizedBox(width: 16.0)),
//                     ),
//                   ].divide(SizedBox(height: 16.0)),
//                 ),
//                 Column(
//                   mainAxisSize: MainAxisSize.max,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '지역선택',
//                       style: FlutterFlowTheme.of(context).titleMedium.override(
//                             fontFamily: 'Inter Tight',
//                             letterSpacing: 0.0,
//                           ),
//                     ),
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 50.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context)
//                                   .primaryBackground,
//                               borderRadius: BorderRadius.circular(24.0),
//                               border: Border.all(
//                                 color: FlutterFlowTheme.of(context).alternate,
//                                 width: 1.0,
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   0.0, 16.0, 0.0, 16.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     '서울시',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryText,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Icon(
//                                     Icons.keyboard_arrow_down,
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryText,
//                                     size: 24.0,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: Container(
//                             height: 50.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context)
//                                   .primaryBackground,
//                               borderRadius: BorderRadius.circular(24.0),
//                               border: Border.all(
//                                 color: FlutterFlowTheme.of(context).alternate,
//                                 width: 1.0,
//                               ),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsetsDirectional.fromSTEB(
//                                   0.0, 16.0, 0.0, 16.0),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     '구로구',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryText,
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Icon(
//                                     Icons.keyboard_arrow_down,
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryText,
//                                     size: 24.0,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ].divide(SizedBox(width: 16.0)),
//                     ),
//                   ].divide(SizedBox(height: 16.0)),
//                 ),
//                 Column(
//                   mainAxisSize: MainAxisSize.max,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Text(
//                           '요청서 상세내용 작성',
//                           style:
//                               FlutterFlowTheme.of(context).titleMedium.override(
//                                     fontFamily: 'Inter Tight',
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '(필수)',
//                           style:
//                               FlutterFlowTheme.of(context).bodySmall.override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).error,
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                     TextFormField(
//                       controller: _model.textController1,
//                       focusNode: _model.textFieldFocusNode1,
//                       autofocus: false,
//                       obscureText: false,
//                       decoration: InputDecoration(
//                         hintText: '제목을 입력하세요',
//                         hintStyle:
//                             FlutterFlowTheme.of(context).bodyMedium.override(
//                                   fontFamily: 'Inter',
//                                   letterSpacing: 0.0,
//                                 ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: FlutterFlowTheme.of(context).alternate,
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: Color(0x00000000),
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         errorBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: Color(0x00000000),
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         focusedErrorBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: Color(0x00000000),
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         filled: true,
//                         fillColor:
//                             FlutterFlowTheme.of(context).primaryBackground,
//                       ),
//                       style: FlutterFlowTheme.of(context).bodyMedium.override(
//                             fontFamily: 'Inter',
//                             letterSpacing: 0.0,
//                           ),
//                       minLines: 1,
//                       validator:
//                           _model.textController1Validator.asValidator(context),
//                     ),
//                     TextFormField(
//                       controller: _model.textController2,
//                       focusNode: _model.textFieldFocusNode2,
//                       autofocus: false,
//                       obscureText: false,
//                       decoration: InputDecoration(
//                         hintText: '내용을 500자 이내로 입력해주세요',
//                         hintStyle:
//                             FlutterFlowTheme.of(context).bodyMedium.override(
//                                   fontFamily: 'Inter',
//                                   letterSpacing: 0.0,
//                                 ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: FlutterFlowTheme.of(context).alternate,
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: Color(0x00000000),
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         errorBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: Color(0x00000000),
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         focusedErrorBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                             color: Color(0x00000000),
//                             width: 1.0,
//                           ),
//                           borderRadius: BorderRadius.circular(24.0),
//                         ),
//                         filled: true,
//                         fillColor:
//                             FlutterFlowTheme.of(context).primaryBackground,
//                       ),
//                       style: FlutterFlowTheme.of(context).bodyMedium.override(
//                             fontFamily: 'Inter',
//                             letterSpacing: 0.0,
//                           ),
//                       maxLines: 8,
//                       minLines: 4,
//                       validator:
//                           _model.textController2Validator.asValidator(context),
//                     ),
//                   ].divide(SizedBox(height: 16.0)),
//                 ),
//                 Column(
//                   mainAxisSize: MainAxisSize.max,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '예상 셀핑 시간',
//                       style: FlutterFlowTheme.of(context).titleMedium.override(
//                             fontFamily: 'Inter Tight',
//                             letterSpacing: 0.0,
//                           ),
//                     ),
//                     Container(
//                       height: 50.0,
//                       decoration: BoxDecoration(
//                         color: FlutterFlowTheme.of(context).primaryBackground,
//                         borderRadius: BorderRadius.circular(24.0),
//                         border: Border.all(
//                           color: FlutterFlowTheme.of(context).alternate,
//                           width: 1.0,
//                         ),
//                       ),
//                       child: Padding(
//                         padding: EdgeInsetsDirectional.fromSTEB(
//                             0.0, 16.0, 0.0, 16.0),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.max,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               '30분 정도',
//                               style: FlutterFlowTheme.of(context)
//                                   .bodyMedium
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryText,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                             Icon(
//                               Icons.keyboard_arrow_down,
//                               color: FlutterFlowTheme.of(context).secondaryText,
//                               size: 24.0,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ].divide(SizedBox(height: 16.0)),
//                 ),
//                 Column(
//                   mainAxisSize: MainAxisSize.max,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Text(
//                           '셀핑 지원 방식',
//                           style:
//                               FlutterFlowTheme.of(context).titleMedium.override(
//                                     fontFamily: 'Inter Tight',
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '추후변경가능',
//                           style: FlutterFlowTheme.of(context)
//                               .bodySmall
//                               .override(
//                                 fontFamily: 'Inter',
//                                 color:
//                                     FlutterFlowTheme.of(context).secondaryText,
//                                 letterSpacing: 0.0,
//                               ),
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                     FlutterFlowChoiceChips(
//                       options: [
//                         ChipData(
//                             '비디오\" | video_camera_front \\ \"음성\" | mic \\ \"채팅\" | chat, selected color primary, unselected color primary_background, selected elevation 0, unselected elevation 0, selected text color info, unselected text color secondary_text, chip spacing 12, row spacing 12, selected border color primary, unselected border color alternate, selected border width 2, unselected border width 1, wrapped true\n\n  button 58 - title \"등록 완료')
//                       ],
//                       onChanged: (val) => safeSetState(
//                           () => _model.choiceChipsValue = val?.firstOrNull),
//                       selectedChipStyle: ChipStyle(
//                         backgroundColor: FlutterFlowTheme.of(context).secondary,
//                         textStyle: FlutterFlowTheme.of(context)
//                             .bodyMedium
//                             .override(
//                               fontFamily: 'Inter',
//                               color: FlutterFlowTheme.of(context).primaryText,
//                               letterSpacing: 0.0,
//                             ),
//                         iconColor: FlutterFlowTheme.of(context).primaryText,
//                         iconSize: 18.0,
//                         elevation: 4.0,
//                       ),
//                       unselectedChipStyle: ChipStyle(
//                         backgroundColor: FlutterFlowTheme.of(context).accent4,
//                         textStyle: FlutterFlowTheme.of(context)
//                             .bodySmall
//                             .override(
//                               fontFamily: 'Inter',
//                               color: FlutterFlowTheme.of(context).primaryText,
//                               letterSpacing: 0.0,
//                             ),
//                         iconColor: FlutterFlowTheme.of(context).primaryText,
//                         iconSize: 18.0,
//                         elevation: 4.0,
//                       ),
//                       chipSpacing: 20.0,
//                       multiselect: false,
//                       alignment: WrapAlignment.start,
//                       controller: _model.choiceChipsValueController ??=
//                           FormFieldController<List<String>>(
//                         [],
//                       ),
//                       wrapped: false,
//                     ),
//                   ].divide(SizedBox(height: 16.0)),
//                 ),
//               ].divide(SizedBox(height: 24.0)),
//             ),
//           ].divide(SizedBox(height: 24.0)),
//         ),
//       ),
//     );
//   }
// }
