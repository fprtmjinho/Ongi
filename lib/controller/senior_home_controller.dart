import 'package:flutter/material.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/backend/schema/structs/senior_home_struct.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/helper_home_controller.dart';
import 'package:ongi/generated_by_flutter_flow/components/senior_alarm_pass/senior_alarm_pass_widget.dart';
import 'package:ongi_network/network.dart';
import 'package:dio/dio.dart';

import '../backend/schema/structs/index.dart';
import '../flutter_flow/flutter_flow.dart';

import '../request_body/generated/deny_notification.dart'
    as request_deny_notification;

import '../response_body/generated/get_today_user_schedule.dart'
    as response_get_today_schedule;
import '../response_body/generated/confirm_notification.dart'
    as response_confirm_notification;

import 'logic/token_controller.dart';
import 'package:intl/intl.dart';

// ✅ Live Activity 서비스 직접 사용(DI 없음)
import 'package:ongi/services/live_activity_service.dart';

class SeniorHomeController extends IController {
  List<SeniorHomeStruct> seniorData = [];
  List<CheckBoxStruct> mealState = [];
  List<CheckBoxStruct> medicineState = [];

  SeniorHomeStruct? first;
  SeniorHomeStruct? second;

  // ✅ 서비스 직접 생성
  final LiveActivityService _live = LiveActivityService();

  @override
  Future<void> init() async {
    seniorData = [];
  }

  Future<void> _syncLive() async {
    // first 가 null 이면 서비스가 알아서 end()
    try {
      await _live.syncFrom(first);
    } catch (_) {
      // Live Activities 미지원/예외 무시
    }
  }

  Future sortSeniorHomeItem(BuildContext context) async {
    await init();
    await getController<HelperHomeController>().apiTodayUserSchedule(context);
    await makeData();

    final now = DateTime.now();
    final threshold = now.subtract(const Duration(minutes: 1));

    seniorData
      ..removeWhere((e) => e.dateTime.isBefore(threshold))
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  Future makeData() async {
    final mealData = getController<HelperHomeController>().mealState;
    final medicineData = getController<HelperHomeController>().medicineState;

    for (final data in mealData) {
      final now = DateTime.now();
      final t = DateFormat('HH:mm').parse(data.time!);
      seniorData.add(
        SeniorHomeStruct(
          id: data.id!,
          dateTime: DateTime(now.year, now.month, now.day, t.hour, t.minute),
          name: data.name!,
          type: AlarmType.Meal,
          time: data.time!,
        ),
      );
    }
    for (final data in medicineData) {
      final now = DateTime.now();
      final t = DateFormat('HH:mm').parse(data.time!);
      seniorData.add(
        SeniorHomeStruct(
          id: data.id!,
          dateTime: DateTime(now.year, now.month, now.day, t.hour, t.minute),
          name: data.name!,
          type: AlarmType.Medicine,
          time: data.time!,
        ),
      );
    }
  }

  Future apiTodayUserSchedule(BuildContext context) async {
    await init();
    final request = Request(GetTodayUserSchedule, EmptyRequestBody());
    final response = await sendHttp(
      context,
      request,
      response_get_today_schedule.GetTodayUserSchedule.fromJson,
    );
    if (response.statusCode == 200) {
      saveTodayMealSchedule(response.body!.data!.userMealScheduleList!);
      saveTodayMedicineSchedule(
        response.body!.data!.userMedicationScheduleList!,
      );
    } else if (response.statusCode == 404) {
      // TODO: reissue or go login
    }
  }

  void saveTodayMealSchedule(
    List<response_get_today_schedule.UserMealSchedule> data,
  ) {
    var name = "";
    for (final schedule in data) {
      switch (schedule.mealScheduleName) {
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
      final timeStr = schedule.mealScheduleTime!.substring(0, 5); // "HH:mm"
      mealState.add(
        CheckBoxStruct(
          id: schedule.mealId,
          checked: schedule.status,
          name: name,
          time: timeStr,
          reason: " ",
          none: false,
        ),
      );
    }
  }

  void saveTodayMedicineSchedule(
    List<response_get_today_schedule.UserMedicationSchedule> data,
  ) {
    for (final schedule in data) {
      final timeStr = schedule.medicationTime!; // "HH:mm" 가정
      medicineState.add(
        CheckBoxStruct(
          id: schedule.scheduleId,
          checked: schedule.isTaken,
          name: schedule.medicationName,
          time: timeStr,
          reason: " ",
          none: false,
        ),
      );
    }
  }

  Future getNotification(BuildContext context) async {
    final request = Request(GetNotification, EmptyRequestBody());
    final response = await sendHttp(
      context,
      request,
      response_confirm_notification.ConfirmNotification.fromJson,
    );

    if (response.statusCode == 200) {
      final d = response.body!.data!;
      final now = DateTime.now();
      final t = DateFormat('HH:mm').parse(d.time!);

      final item = SeniorHomeStruct(
        id: d.scheduleId!,
        dateTime: DateTime(now.year, now.month, now.day, t.hour, t.minute),
        name: d.title!,
        type: d.type == 'MEAL' ? AlarmType.Meal : AlarmType.Medicine,
        time: d.time!,
      );
      first = item;

      final idx = seniorData.indexWhere((e) => e.id == item.id);
      if (idx != -1 && (seniorData.length - 1) > idx) {
        second = seniorData[idx + 1];
      } else {
        second = null;
      }

      await _syncLive(); // ✅ first 세팅 직후 동기화
    } else if (response.statusCode == 204) {
      first = null;
      second = null;
      await _syncLive(); // ✅ 종료
    } else if (response.statusCode == 400) {
      // TODO
    } else if (response.statusCode == 401) {
      // TODO
    } else if (response.statusCode == 404) {
      // TODO
    }
  }

  Future confirmNotification(BuildContext context) async {
    final request = Request(ConfirmNotification, EmptyRequestBody());
    final response = await sendHttp(
      context,
      request,
      response_confirm_notification.ConfirmNotification.fromJson,
    );

    if (response.statusCode == 200) {
      final d = response.body!.data!;
      final now = DateTime.now();
      final t = DateFormat('HH:mm').parse(d.time!);

      final item = SeniorHomeStruct(
        id: d.scheduleId!,
        dateTime: DateTime(now.year, now.month, now.day, t.hour, t.minute),
        name: d.title!,
        type: d.type == 'MEAL' ? AlarmType.Meal : AlarmType.Medicine,
        time: d.time!,
      );
      first = item;

      final idx = seniorData.indexWhere((e) => e.id == item.id);
      if (idx != -1 && (seniorData.length - 1) > idx) {
        second = seniorData[idx + 1];
      } else {
        second = null;
      }

      await _syncLive(); // ✅
    } else if (response.statusCode == 204) {
      first = null;
      second = null;
      await _syncLive(); // ✅ 종료
    } else if (response.statusCode == 400) {
      // TODO
    } else if (response.statusCode == 401) {
      // TODO
    } else if (response.statusCode == 404) {
      // TODO
    }

    if (seniorData.isNotEmpty) {
      seniorData.removeAt(0);
    }
  }

  Future denyNotification(BuildContext context, String reason) async {
    final request = Request(
      DenyNotification,
      request_deny_notification.DenyNotification(reason: reason),
    );
    final response = await sendHttp(
      context,
      request,
      response_confirm_notification.ConfirmNotification.fromJson,
    );

    if (response.statusCode == 200) {
      final d = response.body!.data!;
      final now = DateTime.now();
      final t = DateFormat('HH:mm').parse(d.time!);

      final item = SeniorHomeStruct(
        id: d.scheduleId!,
        dateTime: DateTime(now.year, now.month, now.day, t.hour, t.minute),
        name: d.title!,
        type: d.type == 'MEAL' ? AlarmType.Meal : AlarmType.Medicine,
        time: d.time!,
      );
      first = item;

      final idx = seniorData.indexWhere((e) => e.id == item.id);
      if (idx != -1 && (seniorData.length - 1) > idx) {
        second = seniorData[idx + 1];
      } else {
        second = null;
      }

      await _syncLive(); // ✅
    } else if (response.statusCode == 204) {
      first = null;
      second = null;
      await _syncLive(); // ✅ 종료
    } else if (response.statusCode == 401) {
      // TODO
    }

    if (seniorData.isNotEmpty) {
      seniorData.removeAt(0);
    }
  }

  Future<bool?> showSeniorAlarmPassDialog(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return const Dialog(child: SeniorAlarmPassWidget());
      },
    );
  }
}
