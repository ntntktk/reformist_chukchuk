import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_icon_button.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'interest_selection_screen_widget.dart'
    show InterestSelectionScreenWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class InterestSelectionScreenModel
    extends FlutterFlowModel<InterestSelectionScreenWidget> {
  Set<String> selectedCategories = {};

  void updateSelectedCategories(String category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
    onUpdate();
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
