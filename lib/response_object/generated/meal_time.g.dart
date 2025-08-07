// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_time.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealTime _$MealTimeFromJson(Map<String, dynamic> json) => MealTime(
  hour: json['hour'] as String?,
  minute: json['minute'] as String?,
  second: json['second'] as String?,
  nano: json['nano'] as String?,
);

Map<String, dynamic> _$MealTimeToJson(MealTime instance) => <String, dynamic>{
  'hour': instance.hour,
  'minute': instance.minute,
  'second': instance.second,
  'nano': instance.nano,
};
