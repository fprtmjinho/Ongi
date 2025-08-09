import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'senior_home_widget.dart' show SeniorHomeWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

class SeniorHomeModel extends FlutterFlowModel<SeniorHomeWidget> {
  ///  Local state fields for this page.

  List<SeniorHomeStruct> itemList = [];
  void addToItemList(SeniorHomeStruct item) => itemList.add(item);
  void removeFromItemList(SeniorHomeStruct item) => itemList.remove(item);
  void removeAtIndexFromItemList(int index) => itemList.removeAt(index);
  void insertAtIndexInItemList(int index, SeniorHomeStruct item) =>
      itemList.insert(index, item);
  void updateItemListAtIndex(int index, Function(SeniorHomeStruct) updateFn) =>
      itemList[index] = updateFn(itemList[index]);

  SeniorHomeStruct? first;


  SeniorHomeStruct? second;

  ///  State fields for stateful widgets in this page.

  AudioPlayer? soundPlayer;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
