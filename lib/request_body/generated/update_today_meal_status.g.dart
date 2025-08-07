// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_today_meal_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateTodayMealStatus _$UpdateTodayMealStatusFromJson(
  Map<String, dynamic> json,
) => UpdateTodayMealStatus(
  status: json['status'] as bool,
  scheduleId: (json['scheduleId'] as num).toInt(),
);

Map<String, dynamic> _$UpdateTodayMealStatusToJson(
  UpdateTodayMealStatus instance,
) => <String, dynamic>{
  'status': instance.status,
  'scheduleId': instance.scheduleId,
};
