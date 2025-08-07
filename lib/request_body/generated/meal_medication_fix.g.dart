// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_medication_fix.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealMedicationFix _$MealMedicationFixFromJson(Map<String, dynamic> json) =>
    MealMedicationFix(
      medicationName: json['medicationName'] as String,
      intakeTiming: json['intakeTiming'] as String,
      mealTypes: (json['mealTypes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      remindAfterMinutes: (json['remindAfterMinutes'] as num).toInt(),
      medicationScheduleId: (json['medicationScheduleId'] as num).toInt(),
    );

Map<String, dynamic> _$MealMedicationFixToJson(MealMedicationFix instance) =>
    <String, dynamic>{
      'medicationName': instance.medicationName,
      'intakeTiming': instance.intakeTiming,
      'mealTypes': instance.mealTypes,
      'remindAfterMinutes': instance.remindAfterMinutes,
      'medicationScheduleId': instance.medicationScheduleId,
    };
