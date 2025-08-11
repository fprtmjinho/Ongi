import 'package:flutter/material.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi_network/network.dart';
import '../backend/schema/structs/index.dart';

import '../flutter_flow/flutter_flow_calendar.dart';
import '../request_body/generated/get_month_user_schedule.dart' as request_get_month_schedule;

import '../response_body/generated/get_month_user_schedule.dart' as response_get_month_schedule;
import '../response_body/generated/get_today_user_schedule.dart' as response_get_today_schedule;

class HelperRecordController  extends IController {
  List<CalendarDataStruct> data = [];

  List<CheckBoxStruct> mealState = [];
  List<CheckBoxStruct> medicineState = [];

  @override
  Future<void> init() {
    initData();
    initNotData();
    return super.init();
  }
  void initData(){
    data = [];
  }
  void initNotData(){
    mealState = [];
    medicineState = [];
  }
  Future apiMonthUserSchedule(BuildContext context, String date) async {
    var request = Request(
        GetMonthUserSchedule, request_get_month_schedule.GetMonthUserSchedule(date: date));
    var response = await sendHttp(
        context, request,
        response_get_month_schedule.GetMonthUserSchedule.fromJson);
    if (response.statusCode == 200){
      initData();
      saveNotTakenMealDate(response.body!.data!.notTakenMealDates!);
      saveNotTakenMedicationDate(response.body!.data!.notTakenMedicationDates!);
    }else if(response.statusCode == 404){
      //TODO : reissue or login page
    }
  }
  void saveNotTakenMealDate(List<String> data){
    data.forEach((date){
      final targetDate = DateTime.parse(date);
      final index = this.data.indexWhere(
            (data) => isSameDay(data.date, targetDate),
      );
      if (index != -1) {
        // 기존 항목 수정
        final old = this.data[index];
        this.data[index] = CalendarDataStruct(
          date: old.date,
          medicine: old.meal, // 수정할 값
          meal: true,
        );
      } else {
        // 새 항목 추가
        this.data.add(CalendarDataStruct(
          date: targetDate,
          medicine: false,
          meal: true,
        ));
      }
    });
  }
  void saveNotTakenMedicationDate(List<String> data) {
    data.forEach((date){
      final targetDate = DateTime.parse(date);
      final index = this.data.indexWhere(
            (data) => isSameDay(data.date, targetDate),
      );
      if (index != -1) {
        // 기존 항목 수정
        final old = this.data[index];
        this.data[index] = CalendarDataStruct(
          date: old.date,
          medicine: true, // 수정할 값
          meal: old.meal,
        );
      } else {
        // 새 항목 추가
        this.data.add(CalendarDataStruct(
          date: targetDate,
          medicine: true,
          meal: false,
        ));
      }
    });
  }
  List<CalendarDataStruct> getMonthUserSchedule(){
    return data;
  }

  //TODO : response에 이유 생기면 넣어야함
  Future apiDateUserSchedule(BuildContext context, String date) async {
    var request = Request(
        GetDateUserSchedule, request_get_month_schedule.GetMonthUserSchedule(date: date));
    var response = await sendHttp(
        context, request,
        response_get_today_schedule.GetTodayUserSchedule.fromJson);
    if(response.statusCode == 200){
      initNotData();
      saveDateMealSchedule(response.body!.data!.userMealScheduleList ?? []);
      saveDateMedicineSchedule(response.body!.data!.userMedicationScheduleList ?? []);
    }else if(response.statusCode == 404){

    }
  }
  void saveDateMealSchedule(List<response_get_today_schedule.UserMealSchedule> data){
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
      String timeStr = schedule.mealScheduleTime!;
      mealState.add(CheckBoxStruct(id: schedule.mealId, checked: schedule.status, name: name, time: timeStr, reason: schedule.notTakenReason, none: false));
    });
  }
  void saveDateMedicineSchedule(List<response_get_today_schedule.UserMedicationSchedule> data){
    data.forEach((schedule){
      String timeStr = schedule.medicationTime!;
      medicineState.add(CheckBoxStruct(id: schedule.scheduleId, checked: schedule.isTaken, name: schedule.medicationName, time: timeStr, reason: schedule.notTakenReason, none: false));
    });
  }
}