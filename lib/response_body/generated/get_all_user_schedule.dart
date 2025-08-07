// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_all_user_schedule.g.dart';

@JsonSerializable()
class GetAllUserSchedule extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  GetAllUserSchedule({
    required super.code,
    required this.data,
  });
  factory GetAllUserSchedule.fromJson(Map<String, dynamic> json) => _$GetAllUserScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetAllUserScheduleToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final List<UserMedicationObject>? userMedicationList;
  final List<UserMealObject>? userMealList;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.userMedicationList,
    required this.userMealList,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class UserMedicationObject {
  ////////////////////////////////////////////////////////////////////////////
  final int? id;
  final String? medicationName;
  final String? type;
  final List<String>? timeList;
  final String? intakeTiming;
  final List<String>? mealTypeList;
  final int? remindAfterMinutes;
  ////////////////////////////////////////////////////////////////////////////

  UserMedicationObject({
    required this.id,
    required this.medicationName,
    required this.type,
    required this.timeList,
    required this.intakeTiming,
    required this.mealTypeList,
    required this.remindAfterMinutes,
  });
  factory UserMedicationObject.fromJson(Map<String, dynamic> json) => _$UserMedicationObjectFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UserMedicationObjectToJson(this);
}

@JsonSerializable()
class UserMealObject {
  ////////////////////////////////////////////////////////////////////////////
  final int? mealId;
  final String? mealType;
  final String? mealTime;
  ////////////////////////////////////////////////////////////////////////////

  UserMealObject({
    required this.mealId,
    required this.mealType,
    required this.mealTime,
  });
  factory UserMealObject.fromJson(Map<String, dynamic> json) => _$UserMealObjectFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UserMealObjectToJson(this);
}