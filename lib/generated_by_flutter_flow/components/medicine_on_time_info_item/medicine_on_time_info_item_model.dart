import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'medicine_on_time_info_item_widget.dart'
    show MedicineOnTimeInfoItemWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MedicineOnTimeInfoItemModel
    extends FlutterFlowModel<MedicineOnTimeInfoItemWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getTimeString] action in medicine_onTime_info_item widget.
  String? timeString;
  // Stores action output result for [Custom Action - getTimeState] action in medicine_onTime_info_item widget.
  TimeState? timeState;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
