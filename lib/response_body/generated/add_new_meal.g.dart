// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_new_meal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddNewMeal _$AddNewMealFromJson(Map<String, dynamic> json) => AddNewMeal(
  code: (json['code'] as num).toInt(),
  mealId: (json['mealId'] as num?)?.toInt(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$AddNewMealToJson(AddNewMeal instance) =>
    <String, dynamic>{
      'code': instance.code,
      'mealId': instance.mealId,
      'message': instance.message,
    };
