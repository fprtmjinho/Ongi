// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_today_user_schedule.g.dart';

@JsonSerializable()
class GetTodayUserSchedule extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  GetTodayUserSchedule({
    required super.code,
    required this.data,
  });
  factory GetTodayUserSchedule.fromJson(Map<String, dynamic> json) => _$GetTodayUserScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetTodayUserScheduleToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final List<UserMedicationSchedule>? userMedicationScheduleList;
  final List<UserMealSchedule>? userMealScheduleList;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.userMedicationScheduleList,
    required this.userMealScheduleList,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class UserMedicationSchedule {
  ////////////////////////////////////////////////////////////////////////////
  final int? scheduleId;
  final DateTime? checkDate;
  final String? medicationName;
  final String? medicationTime;
  final bool? isTaken;
  final String? notTakenReason;
  ////////////////////////////////////////////////////////////////////////////

  UserMedicationSchedule({
    required this.scheduleId,
    required this.checkDate,
    required this.medicationName,
    required this.medicationTime,
    required this.isTaken,
    required this.notTakenReason,
  });
  factory UserMedicationSchedule.fromJson(Map<String, dynamic> json) => _$UserMedicationScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UserMedicationScheduleToJson(this);
}

@JsonSerializable()
class UserMealSchedule {
  ////////////////////////////////////////////////////////////////////////////
  final int? scheduleId;
  final DateTime? mealScheduleDate;
  final String? mealScheduleName;
  final String? mealScheduleTime;
  final bool? status;
  final int? mealId;
  final String? notTakenReason;
  ////////////////////////////////////////////////////////////////////////////

  UserMealSchedule({
    required this.scheduleId,
    required this.mealScheduleDate,
    required this.mealScheduleName,
    required this.mealScheduleTime,
    required this.status,
    required this.mealId,
    required this.notTakenReason,
  });
  factory UserMealSchedule.fromJson(Map<String, dynamic> json) => _$UserMealScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UserMealScheduleToJson(this);
}