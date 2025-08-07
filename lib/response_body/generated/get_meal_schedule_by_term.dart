// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_meal_schedule_by_term.g.dart';

@JsonSerializable()
class GetMealScheduleByTerm extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<MealScheduleResponse>? data;
  ////////////////////////////////////////////////////////////////////////////

  GetMealScheduleByTerm({
    required super.code,
    required this.data,
  });
  factory GetMealScheduleByTerm.fromJson(Map<String, dynamic> json) => _$GetMealScheduleByTermFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetMealScheduleByTermToJson(this);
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