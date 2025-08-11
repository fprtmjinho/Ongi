import 'package:flutter/material.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/backend/schema/structs/senior_home_struct.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/helper_home_controller.dart';
import 'package:ongi_network/network.dart';
import 'package:dio/dio.dart';

import '../backend/schema/structs/index.dart';
import '../flutter_flow/flutter_flow.dart';

import '../response_body/generated/get_today_user_schedule.dart' as response_get_today_schedule;
import 'logic/token_controller.dart';

class SeniorHomeController extends IController{
  List<SeniorHomeStruct> seniorData = [];
  List<CheckBoxStruct> mealState = [];
  List<CheckBoxStruct> medicineState = [];

  @override
  Future<void> init() async {
    // TODO: implement init
    seniorData = [];
  }

  Future sortSeniorHomeItem(BuildContext context) async {
    init();
    await getController<HelperHomeController>().apiTodayUserSchedule(context);
    await makeData();
    DateTime now = DateTime.now();
    DateTime threshold = now.subtract(Duration(minutes: 30));
    seniorData
      ..removeWhere((element) => element.dateTime.isBefore(threshold))
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }
  Future makeData() async {
    var mealData = getController<HelperHomeController>().mealState;
    var medicineData = getController<HelperHomeController>().medicineState;
    mealData.forEach((data){
      final now = DateTime.now();
      final format = DateFormat('HH:mm');
      final time = format.parse(data.time!);
      var item = SeniorHomeStruct(
          id: data.id!,
          dateTime: DateTime(now.year, now.month, now.day, time.hour, time.minute),
          name: data.name!,
          type: AlarmType.Meal,
          time: '${data.time!}:00'
      );
      seniorData.add(item);
    });
    medicineData.forEach((data){
      final now = DateTime.now();
      final format = DateFormat('HH:mm');
      final time = format.parse(data.time!);
      var item = SeniorHomeStruct(
          id: data.id!,
          dateTime: DateTime(now.year, now.month, now.day, time.hour, time.minute),
          name: data.name!,
          type: AlarmType.Medicine,
          time: '${data.time!}:00'
      );
      seniorData.add(item);
    });
    print("make");
    print(getController<SeniorHomeController>().seniorData.length);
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
      mealState.add(CheckBoxStruct(id: schedule.mealId, checked: schedule.status, name: name, time: timeStr, reason: " ", none: false));
    });
  }
  void saveTodayMedicineSchedule(List<response_get_today_schedule.UserMedicationSchedule> data){
    data.forEach((schedule){
      String timeStr = schedule.medicationTime!;
      medicineState.add(CheckBoxStruct(id: schedule.scheduleId, checked: schedule.isTaken, name: schedule.medicationName, time: timeStr, reason: " ", none : false));
    });
  }
  Future checkSchedule(BuildContext context, SeniorHomeStruct data) async {
    if (data.type == AlarmType.Meal){
      checkMealSchedule(context, data);
    }else if (data.type == AlarmType.Medicine){
      checkMedicationSchedule(context, data);
    }
  }
  Future checkMealSchedule(BuildContext context, SeniorHomeStruct data) async {
    String uri = 'https://ongissu.shop/meal-schedules/';
    uri = uri + data.id.toString();
    uri = '$uri/status';

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);
    final response = await dio.put(
      uri,
      data: {
        "status": true,
        "reason": ""
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );
    if (response.statusCode == 200){

    }else if(response.statusCode == 400){

    }else if(response.statusCode == 401){

    }else if(response.statusCode == 404){

    }
  }
  Future checkMedicationSchedule(BuildContext context, SeniorHomeStruct data) async {
    String uri = 'https://ongissu.shop/medication-schedules/';
    uri = uri + data.id.toString();

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);
    final response = await dio.put(
      uri,
      data: {
        "isTaken": true,
        "notTakenReason": ""
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );
    if (response.statusCode == 200){

    }else if (response.statusCode == 403){

    }else if (response.statusCode == 404){

    }
  }
}