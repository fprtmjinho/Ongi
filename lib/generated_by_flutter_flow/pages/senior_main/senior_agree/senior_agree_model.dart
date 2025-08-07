import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/orange_button/orange_button_widget.dart';
import '/generated_by_flutter_flow/components/white_button/white_button_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'senior_agree_widget.dart' show SeniorAgreeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SeniorAgreeModel extends FlutterFlowModel<SeniorAgreeWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Checkbox widget.
  bool? checkboxValue1;
  // State field(s) for Checkbox widget.
  bool? checkboxValue2;
  // State field(s) for Checkbox widget.
  bool? checkboxValue3;
  // State field(s) for Checkbox widget.
  bool? checkboxValue4;
  // Model for white_button component.
  late WhiteButtonModel whiteButtonModel;
  // Model for orange_button component.
  late OrangeButtonModel orangeButtonModel;
  // Stores action output result for [Custom Action - checkAgree] action in orange_button widget.
  bool? agreeCheck;

  @override
  void initState(BuildContext context) {
    whiteButtonModel = createModel(context, () => WhiteButtonModel());
    orangeButtonModel = createModel(context, () => OrangeButtonModel());
  }

  @override
  void dispose() {
    whiteButtonModel.dispose();
    orangeButtonModel.dispose();
  }
}
