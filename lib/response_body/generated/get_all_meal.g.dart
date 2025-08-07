// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_meal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllMeal _$GetAllMealFromJson(Map<String, dynamic> json) => GetAllMeal(
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => MealResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetAllMealToJson(GetAllMeal instance) =>
    <String, dynamic>{'code': instance.code, 'data': instance.data};

MealResponse _$MealResponseFromJson(Map<String, dynamic> json) => MealResponse(
  mealId: (json['mealId'] as num?)?.toInt(),
  mealType: json['mealType'] as String?,
  time: (json['time'] as List<dynamic>?)
      ?.map((e) => LocalTime.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MealResponseToJson(MealResponse instance) =>
    <String, dynamic>{
      'mealId': instance.mealId,
      'mealType': instance.mealType,
      'time': instance.time,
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
