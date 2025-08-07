// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_today_meal_status.g.dart';

@JsonSerializable()
class UpdateTodayMealStatus extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final bool status;
  final int scheduleId;
  ////////////////////////////////////////////////////////////////////////////

  UpdateTodayMealStatus({
    required this.status,
    required this.scheduleId,
  });
  factory UpdateTodayMealStatus.fromJson(Map<String, dynamic> json) => _$UpdateTodayMealStatusFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UpdateTodayMealStatusToJson(this);
}