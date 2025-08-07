import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/check_box/check_box_widget.dart';
import '/generated_by_flutter_flow/components/helper_main_title/helper_main_title_widget.dart';
import 'dart:ui';
import 'helper_home_widget.dart' show HelperHomeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HelperHomeModel extends FlutterFlowModel<HelperHomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for helper_main_title component.
  late HelperMainTitleModel helperMainTitleModel;
  // Model for check_box component.
  late CheckBoxModel checkBoxModel1;
  // Model for check_box component.
  late CheckBoxModel checkBoxModel2;

  @override
  void initState(BuildContext context) {
    helperMainTitleModel = createModel(context, () => HelperMainTitleModel());
    checkBoxModel1 = createModel(context, () => CheckBoxModel());
    checkBoxModel2 = createModel(context, () => CheckBoxModel());
  }

  @override
  void dispose() {
    helperMainTitleModel.dispose();
    checkBoxModel1.dispose();
    checkBoxModel2.dispose();
  }
}
