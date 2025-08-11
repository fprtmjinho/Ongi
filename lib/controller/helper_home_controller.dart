import 'package:flutter/material.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi_network/network.dart';

import '../backend/schema/structs/index.dart';
import '../response_body/generated/get_today_user_schedule.dart' as response_get_today_schedule;
class HelperHomeController extends IController {
  List<CheckBoxStruct> mealState = [];
  List<CheckBoxStruct> medicineState = [];

  @override
  Future<void> init() async {
    // TODO: implement init
    mealState = [];
    medicineState = [];
  }

  Future apiTodayUserSchedule(BuildContext context) async {
    init();
    var request = Request(
        GetTodayUserSchedule, EmptyRequestBody());
    var response = await sendHttp(
        context, request,
        response_get_today_schedule.GetTodayUserSchedule.fromJson);
    if (response.statusCode == 200) {
      saveTodayMealSchedule(response.body!.data!.userMealScheduleList!);
      saveTodayMedicineSchedule(response.body!.data!.userMedicationScheduleList!);
    } else if (response.statusCode == 404) {
      // TODO : reissue or login page
    }
  }
  void saveTodayMealSchedule(List<response_get_today_schedule.UserMealSchedule> data){
    var name = "";
    data.forEach((schedule){
      switch (schedule.mealScheduleName){
        case "BREAKFAST":
          name = "아침식사";
          break;
        case "LUNCH":
          name = "점심식사";
          break;
        case "DINNER":
          name = "저녁식사";
          break;
      }
      String timeStr = schedule.mealScheduleTime!.substring(0, 5);
      mealState.add(CheckBoxStruct(id: schedule.mealId, checked: schedule.status, name: name, time: timeStr, reason: " ", none: true));
    });
  }
  void saveTodayMedicineSchedule(List<response_get_today_schedule.UserMedicationSchedule> data){
    data.forEach((schedule){
      String timeStr = schedule.medicationTime!;
      medicineState.add(CheckBoxStruct(id: schedule.scheduleId, checked: schedule.isTaken, name: schedule.medicationName, time: timeStr, reason: " ", none : true));
    });
  }
}