import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/user_controller.dart';
import 'package:ongi/custom_code/widgets/index.dart';
import 'package:ongi/custom_code/widgets/medicine_time_picker.dart';
import 'package:ongi/widgets/medicine/medicine_type_selector.dart';
import 'package:ongi_network/network.dart';

import '../backend/schema/structs/index.dart';
import 'package:http_parser/http_parser.dart';
import 'package:dio/dio.dart';

import '../flutter_flow/flutter_flow.dart';
import '../generated_by_flutter_flow/components/medicine_meal/medicine_meal_widget.dart';
import '../generated_by_flutter_flow/components/medicine_on_time/medicine_on_time_widget.dart';
import '../generated_by_flutter_flow/components/medicine_type_selector/medicine_type_selector_widget.dart';

import '../request_body/generated/meal_medication_add.dart' as request_meal_medication_add;
import '../request_body/generated/add_new_meal.dart' as request_add_new_meal;
import '../request_body/generated/time_medication_add.dart' as request_medication_time_add;

import '../response_body/generated/get_all_user_schedule.dart' as response_get_all_schedule;
import '../response_body/generated/meal_medication_add.dart' as response_meal_medication_add;
import '../response_body/generated/add_new_meal.dart' as response_add_new_meal;
import '../response_body/generated/time_medication_add.dart' as response_medication_time_add;
import 'logic/token_controller.dart';

class HelperScheduleController extends IController {
  List<MealTimeBoxStruct> mealTimeBox = [];
  List<MedicineInfoStruct> medicineInfo = [];

  @override
  Future<void> init() async {
    mealTimeBox = [];
    medicineInfo = [];
  }

  Future apiAllUserSchedule(BuildContext context) async {
    init();
    var request = Request(
        GetAllUserSchedule, EmptyRequestBody());
    var response = await sendHttp(
        context, request,
        response_get_all_schedule.GetAllUserSchedule.fromJson);
    if (response.statusCode == 200) {
      saveAllMealSchedule(response.body!.data!.userMealList!);
      saveAllMedicineSchedule(response.body!.data!.userMedicationList!);
    } else if (response.statusCode == 404) {
      // TODO : reissue or login page
    }
  }
  void saveAllMealSchedule(List<response_get_all_schedule.UserMealObject> data){
    var mealType = MealType.BREAKFAST;
    var name = "";
    data.forEach((schedule){
      print(schedule.mealId);
      switch (schedule.mealType){
        case "BREAKFAST":
          mealType = MealType.BREAKFAST;
          name = "아침식사";
          break;
        case "LUNCH":
          mealType = MealType.LUNCH;
          name = "점심식사";
          break;
        case "DINNER":
          mealType = MealType.DINNER;
          name = "저녁식사";
          break;
      }
      String timeStr = schedule.mealTime!;
      mealTimeBox.add(MealTimeBoxStruct(id: schedule.mealId, state: mealType, name: name, time: timeStr));
    });
  }
  void saveAllMedicineSchedule(List<response_get_all_schedule.UserMedicationObject> data){
    data.forEach((schedule){
      switch(schedule.type){
        case "FIXED_TIME":
          var value = getMedicineTimeInfo(schedule);
          medicineInfo.add(value);
        case "MEAL_BASED":
          var value = getMedicineMealInfo(schedule);
          medicineInfo.add(value);
      }
    });
  }

  MedicineInfoStruct getMedicineMealInfo(response_get_all_schedule.UserMedicationObject schedule) {
    var mealInfo = MedicineMealInfoStruct(before: false, after: false, breakfast: false, lunch: false, dinner: false);
    switch(schedule.intakeTiming){
      case "BEFORE_MEAL":
        mealInfo.before = true;
        break;
      case "AFTER_MEAL":
        mealInfo.after = true;
        break;
    }
    schedule.mealTypeList!.forEach((data){
      switch(data){
        case "BREAKFAST":
          mealInfo.breakfast = true;
          break;
        case "LUNCH":
          mealInfo.lunch = true;
          break;
        case "DINNER":
          mealInfo.dinner = true;
          break;
      }
    });
    var medicine = MedicineInfoStruct(
        id: schedule.id,
        name: schedule.medicationName!,
        state: MedicineInfoState.Meal,
        mealInfo: mealInfo,
        onTimeInfo: []
    );
    return medicine;
  }
  MedicineInfoStruct getMedicineTimeInfo(response_get_all_schedule.UserMedicationObject schedule) {
    var mealInfo = MedicineMealInfoStruct(before: false, after: false, breakfast: false, lunch: false, dinner: false);
    List<MedicineOnTimeInfoStruct> onTimeInfo = <MedicineOnTimeInfoStruct>[];
    schedule.timeList!.forEach((data){
      final now = DateTime.now();
      final parts = data.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      onTimeInfo.add(MedicineOnTimeInfoStruct(id: 0, time: DateTime(now.year, now.month, now.day, hour, minute)));
    });
    var medicine = MedicineInfoStruct(
        id: schedule.id,
        name: schedule.medicationName!,
        state: MedicineInfoState.OnTime,
        mealInfo: mealInfo,
        onTimeInfo: onTimeInfo
    );
    return medicine;
  }
  Future showMedicineTypeSelectorDialog(BuildContext context, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    await showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
              child: MedicineTypeSelectorWidget(onApiComplete: onApiComplete)
          );
        });
  }
  Future showMedicineOnTimeDialog(BuildContext context, String name, int? id, bool edit, List<MedicineOnTimeInfoStruct>? time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    if (!edit) {
      Navigator.pop(context);
    }
    await showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
              child: MedicineOnTimeWidget(name: name, id: id, edit: edit, timeList : time, onApiComplete: onApiComplete)
          );
        });

  }
  Future showMedicineMealDialog(BuildContext context, String name, int? id, bool edit, MedicineMealInfoStruct? data, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    if(!edit){
      Navigator.pop(context);
    }
    await showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
              child: MedicineMealWidget(name: name, data: data, id: id, edit: edit, onApiComplete: onApiComplete)
          );
        });
  }
  Future saveMedicineMeal(BuildContext context, String name, List<TimeState> timeState, MealState mealState, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    var intakeTiming = "";
    switch (mealState){
      case MealState.after:
        intakeTiming = "AFTER_MEAL";
        break;
      case MealState.before:
        intakeTiming = "BEFORE_MEAL";
        break;
      case MealState.None:
      // TODO: Handle this case.
        throw UnimplementedError();
    }
    List<String> mealTypeList = [];
    timeState.forEach((data){
      if (data == TimeState.Breakfast){
        mealTypeList.add("BREAKFAST");
      }else if(data == TimeState.Lunch){
        mealTypeList.add("LUNCH");
      }else if(data == TimeState.Dinner){
        mealTypeList.add("DINNER");
      }
    });
    var timing = getController<UserController>().alertMax;
    var request = Request(
        MealMedicationAdd, request_meal_medication_add.MealMedicationAdd(medicationName: name, intakeTiming: intakeTiming, mealTypeList: mealTypeList, remindAfterMinutes: int.parse(timing!)));
    var response = await sendHttp(
        context, request,
        response_meal_medication_add.MealMedicationAdd.fromJson);
    if(response.statusCode == 201){
      await apiAllUserSchedule(context);
      onApiComplete(mealTimeBox, medicineInfo);
      Navigator.pop(context);
    }else if(response.statusCode == 404){
      //TODO : reissue or login page
    }else if(response.statusCode == 409){

    }
  }
  Future showMealTimePickerDialog(BuildContext context, MealTimeBoxStruct? data, bool edit, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    await showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
              child: MealTimePicker(edit: edit, initialMealData : data, onApiComplete: onApiComplete)
          );
        });
  }
  Future saveMeal(BuildContext context, String name, String time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async{
    var mealType = "";
    if (name.toLowerCase() == "breakfast" || name == "아침"){
      mealType = "BREAKFAST";
    }else if(name.toLowerCase() == "lunch" || name == "점심"){
      mealType = "LUNCH";
    }else if(name.toLowerCase() == "dinner" || name == "저녁"){
      mealType = "DINNER";
    }
    var request = Request(
        AddNewMeal, request_add_new_meal.AddNewMeal(meal_type: mealType, meal_time: time));
    var response = await sendHttp(
        context, request,
        response_add_new_meal.AddNewMeal.fromJson);
    if(response.statusCode == 201){
      await apiAllUserSchedule(context);
      onApiComplete(mealTimeBox, medicineInfo);
      Navigator.pop(context);
    }else if (response.statusCode == 404){
      //TODO : reissue or login page
    }
  }
  Future editMedicineMeal(BuildContext context, String name, int id, List<TimeState> timeState, MealState mealState, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    String uri = 'https://ongissu.shop/medications/meal-based/';
    uri = uri + id.toString();
    var intakeTiming = "";
    switch (mealState){
      case MealState.after:
        intakeTiming = "AFTER_MEAL";
        break;
      case MealState.before:
        intakeTiming = "BEFORE_MEAL";
        break;
      case MealState.None:
      // TODO: Handle this case.
        throw UnimplementedError();
    }
    List<String> mealTypeList = [];
    timeState.forEach((data){
      if (data == TimeState.Breakfast){
        mealTypeList.add("BREAKFAST");
      }else if(data == TimeState.Lunch){
        mealTypeList.add("LUNCH");
      }else if(data == TimeState.Dinner){
        mealTypeList.add("DINNER");
      }
    });
    var timing = getController<UserController>().alertMax;

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);

    final response = await dio.put(
      uri,
      data: {
        "medicationName": name,
        "intakeTiming": intakeTiming,
        "mealTypes": mealTypeList,
        "remindAfterMinutes": int.parse(timing!),
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 204) {
      await apiAllUserSchedule(context);
      onApiComplete(mealTimeBox, medicineInfo);
    } else if (response.statusCode == 404){
      // TODO : reissue or loginPage
    }
  }

  // TODO : api Test 해야함
  Future editMedicineTime(BuildContext context, String name, int id, List<MedicineOnTimeInfoStruct> time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async{
    String uri = 'https://ongissu.shop/medications/fixed-time/';
    print(id);
    uri = uri + id.toString();
    List<String> timeList = [];
    time.forEach((data){
      timeList.add(DateFormat('HH:mm').format(data.time!));
    });
    timeList.forEach((data){
      print(data);
    });
    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);

    final response = await dio.put(
      uri,
      data: {
        "medicationName": name,
        "timeList": timeList
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 204) {
      await apiAllUserSchedule(context);
      onApiComplete(mealTimeBox, medicineInfo);
    } else if (response.statusCode == 403){
      print("권한 없음");
    } else if (response.statusCode == 404){
      // TODO : reissue or loginPage
    }
  }
  Future deleteMedicine(BuildContext context, MedicineInfoStruct data, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    String uri = 'https://ongissu.shop/medications/';
    uri = uri + data.id.toString();

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);

    final response = await dio.delete(
      uri,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 204) {
      medicineInfo.removeWhere((n) => n.id == data.id);
      onApiComplete(mealTimeBox, medicineInfo);
    } else if (response.statusCode == 403){
      print("권한 없음");
    } else if (response.statusCode == 404){
      // TODO : reissue or loginPage
    }
  }
  Future editMeal(BuildContext context, int id, String name, String time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    String uri = 'https://ongissu.shop/meals/meal/';
    uri = uri + id.toString();

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);

    var mealType = "";
    if (name.toLowerCase() == "breakfast" || name == "아침식사"){
      mealType = "BREAKFAST";
    }else if(name.toLowerCase() == "lunch" || name == "점심식사"){
      mealType = "LUNCH";
    }else if(name.toLowerCase() == "dinner" || name == "저녁식사"){
      mealType = "DINNER";
    }
    final response = await dio.put(
      uri,
      data: {
        "meal_type": mealType,
        "meal_time": time
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 204) {
      await apiAllUserSchedule(context);
      onApiComplete(mealTimeBox, medicineInfo);
    } else if (response.statusCode == 404){
      // TODO : reissue or loginPage
    }
  }

  Future deleteMeal(BuildContext context, int id, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async {
    String uri = 'https://ongissu.shop/meals/';
    uri = uri + id.toString();

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);
    final response = await dio.delete(
      uri,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 204) {
      mealTimeBox.removeWhere((data) => data.id == id);
      onApiComplete(mealTimeBox, medicineInfo);
    } else if (response.statusCode == 403){
      print("권한 없음");
    } else if (response.statusCode == 404){
      // TODO : reissue or loginPage
    }
  }
  Future<MedicineOnTimeInfoStruct> showMedicineTimePickerDialog(BuildContext context, int cnt, String name) async {
    DateTime? selectedDateTime = await showDialog<DateTime>(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
              child: MedicineTimePicker(name: name)
          );
        });
    var result = MedicineOnTimeInfoStruct(id : cnt+1, time: selectedDateTime);
    return result;
  }
  Future saveMedicineTime(BuildContext context, String name, List<MedicineOnTimeInfoStruct> time, void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete) async{
    List<String> timeList = [];
    time.forEach((data){
      timeList.add(DateFormat('HH:mm').format(data.time!));
    });
    var request = Request(
        TimeMedicationAdd, request_medication_time_add.TimeMedicationAdd(medicationName: name, timeList: timeList, remindAfterMinutes: int.parse(getController<UserController>().alertMax!)));
    var response = await sendHttp(
        context, request,
        response_medication_time_add.TimeMedicationAdd.fromJson);
    if(response.statusCode == 201){
      await apiAllUserSchedule(context);
      onApiComplete(mealTimeBox, medicineInfo);
      Navigator.pop(context);
    }else if(response.statusCode == 404){
      // TODO reissue or login page
    }
  }
  Future sendPicture(BuildContext context, File image) async {
    final uri = 'https://ongissu.shop/ai/ocr/extract-text';

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        image.path,
        filename: 'photo.jpg',
        contentType: MediaType('image', 'jpeg'),
      ),
    });

    final fileSize = await image.length(); // 바이트 단위
    final sizeInMB = fileSize / (1024 * 1024);
    print('사진 용량: ${sizeInMB.toStringAsFixed(2)} MB');
    final response = await dio.post(
      uri,
      data: formData,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      ),
    );
    if (response.statusCode == 200) {
      print('업로드 성공');
    } else {
      print('업로드 실패: ${response.statusCode}');
    }
  }
}