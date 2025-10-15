// import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_choice_chips.dart';
// import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
// import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
// import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
// import 'package:lms_app/_flutterflow/flutter_flow/form_field_controller.dart';

// import 'dart:io';
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:lms_app/_legacy/_ideation/ui/model/ExpertModel.dart';
// import 'package:provider/provider.dart';

// /// CoffeeChatProposalScreen
// class CoffeeChatProposalScreenWidget extends StatefulWidget {
//   final ExpertModel expert;
//   const CoffeeChatProposalScreenWidget({super.key, required this.expert});

//   @override
//   State<CoffeeChatProposalScreenWidget> createState() =>
//       _CoffeeChatProposalScreenWidgetState();
// }

// class _CoffeeChatProposalScreenWidgetState
//     extends State<CoffeeChatProposalScreenWidget> {
//   late CoffeeChatProposalScreenModel _model;

//   final scaffoldKey = GlobalKey<ScaffoldState>();

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => CoffeeChatProposalScreenModel());

//     _model.textController1 ??= TextEditingController();
//     _model.textFieldFocusNode1 ??= FocusNode();

//     _model.textController2 ??= TextEditingController();
//     _model.textFieldFocusNode2 ??= FocusNode();

//     _model.textController3 ??= TextEditingController();
//     _model.textFieldFocusNode3 ??= FocusNode();
//   }

//   @override
//   void dispose() {
//     _model.dispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         FocusScope.of(context).unfocus();
//         FocusManager.instance.primaryFocus?.unfocus();
//       },
//       child: Scaffold(
//         key: scaffoldKey,
//         backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
//         body: SingleChildScrollView(
//           primary: false,
//           child: Column(
//             mainAxisSize: MainAxisSize.max,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 width: MediaQuery.sizeOf(context).width,
//                 height: 200,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
//                     stops: [0, 1],
//                     begin: AlignmentDirectional(0, -1),
//                     end: AlignmentDirectional(0, 1),
//                   ),
//                 ),
//                 child: Padding(
//                   padding: EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.max,
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Coffee Chat Proposal',
//                         style: FlutterFlowTheme.of(context)
//                             .headlineMedium
//                             .override(
//                               fontFamily: 'Inter Tight',
//                               color: Colors.white,
//                               letterSpacing: 0.0,
//                               fontWeight: FontWeight.bold,
//                             ),
//                       ),
//                       Text(
//                         'Schedule a meaningful conversation',
//                         style: FlutterFlowTheme.of(context).bodyLarge.override(
//                               fontFamily: 'Inter',
//                               color: Color(0xFFE0E0E0),
//                               letterSpacing: 0.0,
//                             ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 width: MediaQuery.sizeOf(context).width,
//                 decoration: BoxDecoration(
//                   color: FlutterFlowTheme.of(context).secondaryBackground,
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(0),
//                     bottomRight: Radius.circular(0),
//                     topLeft: Radius.circular(32),
//                     topRight: Radius.circular(32),
//                   ),
//                 ),
//                 child: Padding(
//                   padding: EdgeInsetsDirectional.fromSTEB(32, 24, 32, 24),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.max,
//                     children: [
//                       Material(
//                         color: Colors.transparent,
//                         elevation: 2,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Container(
//                           width: MediaQuery.sizeOf(context).width,
//                           decoration: BoxDecoration(
//                             color:
//                                 FlutterFlowTheme.of(context).primaryBackground,
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           child: Padding(
//                             padding:
//                                 EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
//                             child: Column(
//                               mainAxisSize: MainAxisSize.max,
//                               children: [
//                                 Text(
//                                   'Meeting Details',
//                                   style: FlutterFlowTheme.of(context)
//                                       .headlineSmall
//                                       .override(
//                                         fontFamily: 'Inter Tight',
//                                         color: FlutterFlowTheme.of(context)
//                                             .primaryText,
//                                         letterSpacing: 0.0,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                 ),
//                                 TextFormField(
//                                   controller: _model.textController1,
//                                   focusNode: _model.textFieldFocusNode1,
//                                   autofocus: false,
//                                   obscureText: false,
//                                   decoration: InputDecoration(
//                                     labelText: 'Topic',
//                                     labelStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                     hintStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0xFFE0E0E0),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     errorBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     focusedErrorBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     filled: true,
//                                     fillColor: Colors.white,
//                                   ),
//                                   style: FlutterFlowTheme.of(context)
//                                       .bodyLarge
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         letterSpacing: 0.0,
//                                       ),
//                                   minLines: 1,
//                                   validator: _model.textController1Validator
//                                       .asValidator(context),
//                                 ),
//                                 TextFormField(
//                                   controller: _model.textController2,
//                                   focusNode: _model.textFieldFocusNode2,
//                                   autofocus: false,
//                                   obscureText: false,
//                                   decoration: InputDecoration(
//                                     labelText: 'Description',
//                                     labelStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                     hintStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0xFFE0E0E0),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     errorBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     focusedErrorBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     filled: true,
//                                     fillColor: Colors.white,
//                                   ),
//                                   style: FlutterFlowTheme.of(context)
//                                       .bodyLarge
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         letterSpacing: 0.0,
//                                       ),
//                                   maxLines: 5,
//                                   minLines: 3,
//                                   validator: _model.textController2Validator
//                                       .asValidator(context),
//                                 ),
//                               ].divide(SizedBox(height: 12)),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Material(
//                         color: Colors.transparent,
//                         elevation: 2,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Container(
//                           width: MediaQuery.sizeOf(context).width,
//                           decoration: BoxDecoration(
//                             color:
//                                 FlutterFlowTheme.of(context).primaryBackground,
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           child: Padding(
//                             padding:
//                                 EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
//                             child: Column(
//                               mainAxisSize: MainAxisSize.max,
//                               children: [
//                                 Text(
//                                   'Location Preference',
//                                   style: FlutterFlowTheme.of(context)
//                                       .headlineSmall
//                                       .override(
//                                         fontFamily: 'Inter Tight',
//                                         color: FlutterFlowTheme.of(context)
//                                             .primaryText,
//                                         letterSpacing: 0.0,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                 ),
//                                 FlutterFlowChoiceChips(
//                                   options: [
//                                     ChipData('Coffee Shop', Icons.local_cafe),
//                                     ChipData('Virtual Meet', Icons.video_call),
//                                     ChipData('Office', Icons.business)
//                                   ],
//                                   onChanged: (val) => safeSetState(() => _model
//                                       .choiceChipsValue = val?.firstOrNull),
//                                   selectedChipStyle: ChipStyle(
//                                     backgroundColor:
//                                         FlutterFlowTheme.of(context).primary,
//                                     textStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color:
//                                               FlutterFlowTheme.of(context).info,
//                                           letterSpacing: 0.0,
//                                         ),
//                                     iconColor: FlutterFlowTheme.of(context)
//                                         .primaryText,
//                                     iconSize: 18,
//                                     elevation: 0,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   unselectedChipStyle: ChipStyle(
//                                     backgroundColor:
//                                         FlutterFlowTheme.of(context)
//                                             .secondaryBackground,
//                                     textStyle: FlutterFlowTheme.of(context)
//                                         .bodySmall
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryText,
//                                           letterSpacing: 0.0,
//                                         ),
//                                     iconColor: FlutterFlowTheme.of(context)
//                                         .primaryText,
//                                     iconSize: 18,
//                                     elevation: 0,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   chipSpacing: 8,
//                                   rowSpacing: 8,
//                                   multiselect: false,
//                                   alignment: WrapAlignment.start,
//                                   controller:
//                                       _model.choiceChipsValueController ??=
//                                           FormFieldController<List<String>>(
//                                     [],
//                                   ),
//                                   wrapped: true,
//                                 ),
//                                 // FlutterFlowPlacePicker(
//                                 //   iOSGoogleMapsApiKey: '',
//                                 //   androidGoogleMapsApiKey: '',
//                                 //   webGoogleMapsApiKey: '',
//                                 //   onSelect: (place) async {
//                                 //     safeSetState(
//                                 //         () => _model.placePickerValue = place);
//                                 //   },
//                                 //   defaultText: 'Select Coffee Shop',
//                                 //   icon: Icon(
//                                 //     Icons.place,
//                                 //     color: FlutterFlowTheme.of(context).primary,
//                                 //     size: 16,
//                                 //   ),
//                                 //   buttonOptions: FFButtonOptions(
//                                 //     width: double.infinity,
//                                 //     height: 50,
//                                 //     color: FlutterFlowTheme.of(context)
//                                 //         .secondaryBackground,
//                                 //     textStyle: FlutterFlowTheme.of(context)
//                                 //         .titleSmall
//                                 //         .override(
//                                 //           fontFamily: 'Inter Tight',
//                                 //           color: FlutterFlowTheme.of(context)
//                                 //               .primaryText,
//                                 //           letterSpacing: 0.0,
//                                 //         ),
//                                 //     elevation: 0,
//                                 //     borderSide: BorderSide(
//                                 //       color: Color(0xFFE0E0E0),
//                                 //       width: 1,
//                                 //     ),
//                                 //     borderRadius: BorderRadius.circular(8),
//                                 //   ),
//                                 // ),
//                               ].divide(SizedBox(height: 16)),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Material(
//                         color: Colors.transparent,
//                         elevation: 2,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Container(
//                           width: MediaQuery.sizeOf(context).width,
//                           decoration: BoxDecoration(
//                             color:
//                                 FlutterFlowTheme.of(context).primaryBackground,
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           child: Padding(
//                             padding:
//                                 EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
//                             child: Column(
//                               mainAxisSize: MainAxisSize.max,
//                               children: [
//                                 Text(
//                                   'Proposed Times',
//                                   style: FlutterFlowTheme.of(context)
//                                       .headlineSmall
//                                       .override(
//                                         fontFamily: 'Inter Tight',
//                                         color: FlutterFlowTheme.of(context)
//                                             .primaryText,
//                                         letterSpacing: 0.0,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                 ),
//                                 Row(
//                                   mainAxisSize: MainAxisSize.max,
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Expanded(
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryBackground,
//                                           borderRadius:
//                                               BorderRadius.circular(8),
//                                           border: Border.all(
//                                             color: Color(0xFFE0E0E0),
//                                             width: 1,
//                                           ),
//                                         ),
//                                         child: Padding(
//                                           padding:
//                                               EdgeInsetsDirectional.fromSTEB(
//                                                   12, 12, 12, 12),
//                                           child: Column(
//                                             mainAxisSize: MainAxisSize.max,
//                                             children: [
//                                               Text(
//                                                 'Date',
//                                                 style:
//                                                     FlutterFlowTheme.of(context)
//                                                         .bodyMedium
//                                                         .override(
//                                                           fontFamily: 'Inter',
//                                                           color: FlutterFlowTheme
//                                                                   .of(context)
//                                                               .secondaryText,
//                                                           letterSpacing: 0.0,
//                                                         ),
//                                               ),
//                                               Row(
//                                                 mainAxisSize: MainAxisSize.max,
//                                                 children: [
//                                                   Icon(
//                                                     Icons.calendar_today,
//                                                     color: FlutterFlowTheme.of(
//                                                             context)
//                                                         .primary,
//                                                     size: 24,
//                                                   ),
//                                                   Text(
//                                                     'Select Date',
//                                                     style: FlutterFlowTheme.of(
//                                                             context)
//                                                         .bodyMedium
//                                                         .override(
//                                                           fontFamily: 'Inter',
//                                                           letterSpacing: 0.0,
//                                                         ),
//                                                   ),
//                                                 ].divide(SizedBox(width: 8)),
//                                               ),
//                                             ].divide(SizedBox(height: 8)),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       child: Container(
//                                         width:
//                                             MediaQuery.sizeOf(context).width *
//                                                 0.48,
//                                         decoration: BoxDecoration(
//                                           color: FlutterFlowTheme.of(context)
//                                               .secondaryBackground,
//                                           borderRadius:
//                                               BorderRadius.circular(8),
//                                           border: Border.all(
//                                             color: Color(0xFFE0E0E0),
//                                             width: 1,
//                                           ),
//                                         ),
//                                         child: Padding(
//                                           padding:
//                                               EdgeInsetsDirectional.fromSTEB(
//                                                   12, 12, 12, 12),
//                                           child: Column(
//                                             mainAxisSize: MainAxisSize.max,
//                                             children: [
//                                               Text(
//                                                 'Time',
//                                                 style:
//                                                     FlutterFlowTheme.of(context)
//                                                         .bodyMedium
//                                                         .override(
//                                                           fontFamily: 'Inter',
//                                                           color: FlutterFlowTheme
//                                                                   .of(context)
//                                                               .secondaryText,
//                                                           letterSpacing: 0.0,
//                                                         ),
//                                               ),
//                                               Row(
//                                                 mainAxisSize: MainAxisSize.max,
//                                                 children: [
//                                                   Icon(
//                                                     Icons.access_time,
//                                                     color: FlutterFlowTheme.of(
//                                                             context)
//                                                         .primary,
//                                                     size: 24,
//                                                   ),
//                                                   Text(
//                                                     'Select Time',
//                                                     style: FlutterFlowTheme.of(
//                                                             context)
//                                                         .bodyMedium
//                                                         .override(
//                                                           fontFamily: 'Inter',
//                                                           letterSpacing: 0.0,
//                                                         ),
//                                                   ),
//                                                 ].divide(SizedBox(width: 8)),
//                                               ),
//                                             ].divide(SizedBox(height: 8)),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 FFButtonWidget(
//                                   onPressed: () {
//                                     print('Button pressed ...');
//                                   },
//                                   text: 'Add Alternative Time',
//                                   icon: Icon(
//                                     Icons.add,
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     size: 15,
//                                   ),
//                                   options: FFButtonOptions(
//                                     width: double.infinity,
//                                     height: 40,
//                                     padding: EdgeInsets.all(8),
//                                     iconPadding: EdgeInsetsDirectional.fromSTEB(
//                                         0, 0, 0, 0),
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryBackground,
//                                     textStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           color: FlutterFlowTheme.of(context)
//                                               .primary,
//                                           letterSpacing: 0.0,
//                                         ),
//                                     elevation: 0,
//                                     borderSide: BorderSide(
//                                       color:
//                                           FlutterFlowTheme.of(context).primary,
//                                       width: 1,
//                                     ),
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                 ),
//                               ].divide(SizedBox(height: 16)),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Material(
//                         color: Colors.transparent,
//                         elevation: 2,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Container(
//                           width: MediaQuery.sizeOf(context).width,
//                           decoration: BoxDecoration(
//                             color:
//                                 FlutterFlowTheme.of(context).primaryBackground,
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           child: Padding(
//                             padding:
//                                 EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
//                             child: Column(
//                               mainAxisSize: MainAxisSize.max,
//                               children: [
//                                 Text(
//                                   'Additional Notes',
//                                   style: FlutterFlowTheme.of(context)
//                                       .headlineSmall
//                                       .override(
//                                         fontFamily: 'Inter Tight',
//                                         color: FlutterFlowTheme.of(context)
//                                             .primaryText,
//                                         letterSpacing: 0.0,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                 ),
//                                 TextFormField(
//                                   controller: _model.textController3,
//                                   focusNode: _model.textFieldFocusNode3,
//                                   autofocus: false,
//                                   obscureText: false,
//                                   decoration: InputDecoration(
//                                     labelText:
//                                         'Any specific preferences or requirements?',
//                                     labelStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                     hintStyle: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0xFFE0E0E0),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     errorBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     focusedErrorBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                         color: Color(0x00000000),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     filled: true,
//                                     fillColor: Colors.white,
//                                   ),
//                                   style: FlutterFlowTheme.of(context)
//                                       .bodyLarge
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         letterSpacing: 0.0,
//                                       ),
//                                   maxLines: 4,
//                                   minLines: 2,
//                                   validator: _model.textController3Validator
//                                       .asValidator(context),
//                                 ),
//                               ].divide(SizedBox(height: 16)),
//                             ),
//                           ),
//                         ),
//                       ),
//                       FFButtonWidget(
//                         onPressed: () {
//                           print('Button pressed ...');
//                         },
//                         text: 'Send Proposal',
//                         options: FFButtonOptions(
//                           width: MediaQuery.sizeOf(context).width,
//                           height: 56,
//                           padding: EdgeInsets.all(8),
//                           iconPadding:
//                               EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
//                           color: FlutterFlowTheme.of(context).primary,
//                           textStyle:
//                               FlutterFlowTheme.of(context).titleLarge.override(
//                                     fontFamily: 'Inter Tight',
//                                     color: FlutterFlowTheme.of(context).info,
//                                     letterSpacing: 0.0,
//                                   ),
//                           elevation: 3,
//                           borderRadius: BorderRadius.circular(28),
//                         ),
//                       ),
//                     ].divide(SizedBox(height: 24)),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class CoffeeChatProposalScreenModel
//     extends FlutterFlowModel<CoffeeChatProposalScreenWidget> {
//   ///  State fields for stateful widgets in this page.

//   // State field(s) for TextField widget.
//   FocusNode? textFieldFocusNode1;
//   TextEditingController? textController1;
//   String? Function(BuildContext, String?)? textController1Validator;
//   // State field(s) for TextField widget.
//   FocusNode? textFieldFocusNode2;
//   TextEditingController? textController2;
//   String? Function(BuildContext, String?)? textController2Validator;
//   // State field(s) for ChoiceChips widget.
//   FormFieldController<List<String>>? choiceChipsValueController;
//   String? get choiceChipsValue =>
//       choiceChipsValueController?.value?.firstOrNull;
//   set choiceChipsValue(String? val) =>
//       choiceChipsValueController?.value = val != null ? [val] : [];
//   // State field(s) for PlacePicker widget.
//   FFPlace placePickerValue = FFPlace();
//   // State field(s) for TextField widget.
//   FocusNode? textFieldFocusNode3;
//   TextEditingController? textController3;
//   String? Function(BuildContext, String?)? textController3Validator;

//   @override
//   void initState(BuildContext context) {}

//   @override
//   void dispose() {
//     textFieldFocusNode1?.dispose();
//     textController1?.dispose();

//     textFieldFocusNode2?.dispose();
//     textController2?.dispose();

//     textFieldFocusNode3?.dispose();
//     textController3?.dispose();
//   }
// }
