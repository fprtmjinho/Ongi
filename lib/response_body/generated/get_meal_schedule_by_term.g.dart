// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_meal_schedule_by_term.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMealScheduleByTerm _$GetMealScheduleByTermFromJson(
  Map<String, dynamic> json,
) => GetMealScheduleByTerm(
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => MealScheduleResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetMealScheduleByTermToJson(
  GetMealScheduleByTerm instance,
) => <String, dynamic>{'code': instance.code, 'data': instance.data};

MealScheduleResponse _$MealScheduleResponseFromJson(
  Map<String, dynamic> json,
) => MealScheduleResponse(
  scheduleId: (json['scheduleId'] as num?)?.toInt(),
  mealScheduleDate: json['mealScheduleDate'] as String?,
  mealScheduleTime: (json['mealScheduleTime'] as List<dynamic>?)
      ?.map((e) => LocalTime.fromJson(e as Map<String, dynamic>))
      .toList(),
  status: json['status'] as bool?,
  mealId: (json['mealId'] as num?)?.toInt(),
);

Map<String, dynamic> _$MealScheduleResponseToJson(
  MealScheduleResponse instance,
) => <String, dynamic>{
  'scheduleId': instance.scheduleId,
  'mealScheduleDate': instance.mealScheduleDate,
  'mealScheduleTime': instance.mealScheduleTime,
  'status': instance.status,
  'mealId': instance.mealId,
};

LocalTime _$LocalTimeFromJson(Map<String, dynamic> json) => LocalTime(
  hour: (json['hour'] as num?)?.toInt(),
  minute: (json['minute'] as num?)?.toInt(),
  second: (json['second'] as num?)?.toInt(),
  nano: (json['nano'] as num?)?.toInt(),
);

Map<String, dynamic> _$LocalTimeToJson(LocalTime instance) => <String, dynamic>{
  'hour': instance.hour,
  'minute': instance.minute,
  'second': instance.second,
  'nano': instance.nano,
};
