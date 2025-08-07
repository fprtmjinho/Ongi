// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_all_meal.g.dart';

@JsonSerializable()
class GetAllMeal extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<MealResponse>? data;
  ////////////////////////////////////////////////////////////////////////////

  GetAllMeal({
    required super.code,
    required this.data,
  });
  factory GetAllMeal.fromJson(Map<String, dynamic> json) => _$GetAllMealFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetAllMealToJson(this);
}

@JsonSerializable()
class MealResponse {
  ////////////////////////////////////////////////////////////////////////////
  final int? mealId;
  final String? mealType;
  final List<LocalTime>? time;
  ////////////////////////////////////////////////////////////////////////////

  MealResponse({
    required this.mealId,
    required this.mealType,
    required this.time,
  });
  factory MealResponse.fromJson(Map<String, dynamic> json) => _$MealResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MealResponseToJson(this);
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