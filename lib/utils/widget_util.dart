import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' as material;

import '../backend/schema/enums/dialog_result.dart';
import '../flutter_flow/flutter_flow_util.dart';

Future<DialogResult> showDialog(BuildContext context, {
  required String? title,
  required String? content,
  bool? isVisibleButton1,
  bool? isVisibleButton2,
  String? button1Text,
  String? button2Text,
  Future Function()? button1Action,
  Future Function()? button2Action,
  Future Function()? closeAction,
}) async {
  final completer = Completer<DialogResult>();
  await material.showDialog<DialogResult>(
      context: context,
      builder: (BuildContext context) {
        return PopScope(
            child: SizedBox()
        );
      });

  final result = await completer.future;
  log('[WidgetUtil] Dialog Result: $result');
  return result;
}

void showSnackBar(BuildContext context,
    String message, {
      bool loading = false,
      int duration = 4,
    }) {
  showSnackbar(context, message, loading: loading, duration: duration);
}