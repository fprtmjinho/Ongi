// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_medication_add.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealMedicationAdd _$MealMedicationAddFromJson(Map<String, dynamic> json) =>
    MealMedicationAdd(
      medicationName: json['medicationName'] as String,
      intakeTiming: json['intakeTiming'] as String,
      mealTypeList: (json['mealTypeList'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      remindAfterMinutes: (json['remindAfterMinutes'] as num).toInt(),
    );

Map<String, dynamic> _$MealMedicationAddToJson(MealMedicationAdd instance) =>
    <String, dynamic>{
      'medicationName': instance.medicationName,
      'intakeTiming': instance.intakeTiming,
      'mealTypeList': instance.mealTypeList,
      'remindAfterMinutes': instance.remindAfterMinutes,
    };
