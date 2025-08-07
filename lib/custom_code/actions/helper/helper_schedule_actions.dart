import 'package:flutter/material.dart';

import '../../../backend/schema/enums/enums.dart';
import '../../../flutter_flow/flutter_flow.dart';


// TODO : 시간 받아서 처리
Future<String> getTimeString(
    BuildContext context,
    DateTime time,
    ) async {
  return DateFormat('HH:mm').format(time);
}
Future<TimeState> getTimeState(
    BuildContext context,
    DateTime time,
    ) async {
  final hour = time.hour;

  if (hour >= 4 && hour < 12) {
    return TimeState.Breakfast;
  } else if (hour >= 12 && hour < 18) {
    return TimeState.Lunch;
  } else {
    return TimeState.Dinner;
  }
}