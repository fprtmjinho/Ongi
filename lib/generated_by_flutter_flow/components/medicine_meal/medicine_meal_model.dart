import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'medicine_meal_widget.dart' show MedicineMealWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MedicineMealModel extends FlutterFlowModel<MedicineMealWidget> {
  ///  Local state fields for this component.

  MealState? mealState = MealState.None;

  List<TimeState> timeState = [];
  void addToTimeState(TimeState item) => timeState.add(item);
  void removeFromTimeState(TimeState item) => timeState.remove(item);
  void removeAtIndexFromTimeState(int index) => timeState.removeAt(index);
  void insertAtIndexInTimeState(int index, TimeState item) =>
      timeState.insert(index, item);
  void updateTimeStateAtIndex(int index, Function(TimeState) updateFn) =>
      timeState[index] = updateFn(timeState[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
