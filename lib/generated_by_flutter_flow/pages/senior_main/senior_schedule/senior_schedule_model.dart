import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/check_box/check_box_widget.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'senior_schedule_widget.dart' show SeniorScheduleWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SeniorScheduleModel extends FlutterFlowModel<SeniorScheduleWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for check_box component.
  late CheckBoxModel checkBoxModel1;
  // Model for check_box component.
  late CheckBoxModel checkBoxModel2;

  @override
  void initState(BuildContext context) {
    checkBoxModel1 = createModel(context, () => CheckBoxModel());
    checkBoxModel2 = createModel(context, () => CheckBoxModel());
  }

  @override
  void dispose() {
    checkBoxModel1.dispose();
    checkBoxModel2.dispose();
  }
}
