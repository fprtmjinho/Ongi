import 'package:flutter/cupertino.dart';
import 'package:ongi/controller/helper_schedule_controller.dart';
import 'package:ongi/controller/logic/alarm_controller.dart';

import '../../backend/schema/enums/enums.dart';
import '../../backend/schema/structs/index.dart';
import '../../controller/controller_manager.dart';
import '../../controller/my_info_controller.dart';

MyInfoDataStruct getMyProfile() {
  return getController<MyInfoController>().getMyProfile();
}
Future showMedicineTypeSelectorDialog(BuildContext context) async {
  await getController<HelperScheduleController>().showMedicineTypeSelectorDialog(context);
}
Future showMedicineOnTimeDialog(BuildContext context, String name) async {
  await getController<HelperScheduleController>().showMedicineOnTimeDialog(context, name);
}
Future showMedicineMealDialog(BuildContext context, String name) async {
  await getController<HelperScheduleController>().showMedicineMealDialog(context, name);
}
Future saveMedicineMeal(BuildContext context, String name, List<TimeState> timeState, MealState mealState,) async {
  await getController<HelperScheduleController>().saveMedicineMeal(context, name, timeState, mealState);
}
Future showMealTimePickerDialog(BuildContext context) async {
  await getController<HelperScheduleController>().showMealTimePickerDialog(context);
}
Future<MedicineOnTimeInfoStruct> showMedicineTimePickerDialog(BuildContext context, String name) async {
  return await getController<HelperScheduleController>().showMedicineTimePickerDialog(context, name);
}
Future saveMedicineTime(BuildContext context, String name, List<MedicineOnTimeInfoStruct>time) async{
  await getController<HelperScheduleController>().saveMedicineTime(context, name, time);
}
Future startAlarmChecker(BuildContext context) async {
  getController<AlarmController>().startAlarmChecker(context);
}