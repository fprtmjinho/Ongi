// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'update_today_meal_status.g.dart';

@JsonSerializable()
class UpdateTodayMealStatus extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<UpdateMealScheduleResponse>? data;
  ////////////////////////////////////////////////////////////////////////////

  UpdateTodayMealStatus({
    required super.code,
    required this.data,
  });
  factory UpdateTodayMealStatus.fromJson(Map<String, dynamic> json) => _$UpdateTodayMealStatusFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UpdateTodayMealStatusToJson(this);
}

@JsonSerializable()
class UpdateMealScheduleResponse {
  ////////////////////////////////////////////////////////////////////////////
  final int? mealScheduleId;
  final String? message;
  ////////////////////////////////////////////////////////////////////////////

  UpdateMealScheduleResponse({
    required this.mealScheduleId,
    required this.message,
  });
  factory UpdateMealScheduleResponse.fromJson(Map<String, dynamic> json) => _$UpdateMealScheduleResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UpdateMealScheduleResponseToJson(this);
}