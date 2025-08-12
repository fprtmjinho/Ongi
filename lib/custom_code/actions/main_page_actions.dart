import 'package:flutter/cupertino.dart';
import 'package:ongi/controller/helper_schedule_controller.dart';
import 'package:ongi/controller/logic/alarm_controller.dart';
import 'package:ongi/controller/senior_home_controller.dart';

import '../../backend/schema/enums/enums.dart';
import '../../backend/schema/structs/index.dart';
import '../../controller/controller_manager.dart';
import '../../controller/my_info_controller.dart';

MyInfoDataStruct getMyProfile() {
  return getController<MyInfoController>().getMyProfile();
}
Future showMedicineTypeSelectorDialog(BuildContext context, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().showMedicineTypeSelectorDialog(context, onApiComplete);
}
Future showMedicineOnTimeDialog(BuildContext context, String name, int? id, bool edit, List<MedicineOnTimeInfoStruct>? time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().showMedicineOnTimeDialog(context, name, id, edit, time, onApiComplete);
}
Future showMedicineMealDialog(BuildContext context, String name, int? id, bool edit, MedicineMealInfoStruct? data, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().showMedicineMealDialog(context, name, id, edit, data, onApiComplete);
}
Future saveMedicineMeal(BuildContext context, String name, List<TimeState> timeState, MealState mealState, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().saveMedicineMeal(context, name, timeState, mealState, onApiComplete);
}
Future showMealTimePickerDialog(BuildContext context, MealTimeBoxStruct? data, bool edit, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().showMealTimePickerDialog(context, data, edit, onApiComplete);
}
Future<MedicineOnTimeInfoStruct> showMedicineTimePickerDialog(BuildContext context, int cnt, String name) async {
  return await getController<HelperScheduleController>().showMedicineTimePickerDialog(context, cnt, name);
}
Future saveMedicineTime(BuildContext context, String name, List<MedicineOnTimeInfoStruct>time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async{
  await getController<HelperScheduleController>().saveMedicineTime(context, name, time, onApiComplete);
}
Future editMedicineMeal(BuildContext context, String name, int id, List<TimeState> timeState, MealState mealState, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().editMedicineMeal(context, name, id, timeState, mealState, onApiComplete);
}
Future editMedicineTime(BuildContext context, String name, int id, List<MedicineOnTimeInfoStruct>time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().editMedicineTime(context, name, id, time, onApiComplete);
}
Future deleteMedicine(BuildContext context, MedicineInfoStruct data, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().deleteMedicine(context, data, onApiComplete);
}
Future editMeal(BuildContext context, int id, String name, String time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().editMeal(context, id, name, time, onApiComplete);
}
Future deleteMeal(BuildContext context, int id, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
  await getController<HelperScheduleController>().deleteMeal(context, id, onApiComplete);
}
Future startAlarmChecker(BuildContext context) async {
  getController<AlarmController>().startAlarmChecker(context);
}
Future getNotification(BuildContext context) async {
  await getController<SeniorHomeController>().getNotification(context);
}
Future confirmNotification(BuildContext context) async {
  await getController<SeniorHomeController>().confirmNotification(context);
}
Future denyNotification(BuildContext context, String reason) async {
  await getController<SeniorHomeController>().denyNotification(context, reason);
}