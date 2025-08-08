import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/medicine_on_time_info_item/medicine_on_time_info_item_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'medicine_on_time_widget.dart' show MedicineOnTimeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MedicineOnTimeModel extends FlutterFlowModel<MedicineOnTimeWidget> {
  ///  Local state fields for this component.

  int cnt = 0;
  List<MedicineOnTimeInfoStruct> timeList = [];
  void addToTimeList(MedicineOnTimeInfoStruct item) => timeList.add(item);
  void removeFromTimeList(MedicineOnTimeInfoStruct item) =>
      timeList.remove(item);
  void removeAtIndexFromTimeList(int index) => timeList.removeAt(index);
  void insertAtIndexInTimeList(int index, MedicineOnTimeInfoStruct item) =>
      timeList.insert(index, item);
  void updateTimeListAtIndex(
      int index, Function(MedicineOnTimeInfoStruct) updateFn) =>
      timeList[index] = updateFn(timeList[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - showMedicineTimePickerDialog] action in Button widget.
  MedicineOnTimeInfoStruct? result;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
