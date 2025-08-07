// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_today_meal_schedule.g.dart';

@JsonSerializable()
class GetTodayMealSchedule extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<MealScheduleResponse>? data;
  ////////////////////////////////////////////////////////////////////////////

  GetTodayMealSchedule({
    required super.code,
    required this.data,
  });
  factory GetTodayMealSchedule.fromJson(Map<String, dynamic> json) => _$GetTodayMealScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetTodayMealScheduleToJson(this);
}

@JsonSerializable()
class MealScheduleResponse {
  ////////////////////////////////////////////////////////////////////////////
  final int? scheduleId;
  final String? mealScheduleDate;
  final List<LocalTime>? mealScheduleTime;
  final bool? status;
  final int? mealId;
  ////////////////////////////////////////////////////////////////////////////

  MealScheduleResponse({
    required this.scheduleId,
    required this.mealScheduleDate,
    required this.mealScheduleTime,
    required this.status,
    required this.mealId,
  });
  factory MealScheduleResponse.fromJson(Map<String, dynamic> json) => _$MealScheduleResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MealScheduleResponseToJson(this);
}

@JsonSerializable()
class LocalTime {
  ////////////////////////////////////////////////////////////////////////////
  final int? hour;
  final int? minute;
  final int? second;
  final int? nano;
  ////////////////////////////////////////////////////////////////////////////

  LocalTime({
    required this.hour,
    required this.minute,
    required this.second,
    required this.nano,
  });
  factory LocalTime.fromJson(Map<String, dynamic> json) => _$LocalTimeFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LocalTimeToJson(this);
}