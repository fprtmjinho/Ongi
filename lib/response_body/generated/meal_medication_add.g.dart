// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_medication_add.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealMedicationAdd _$MealMedicationAddFromJson(Map<String, dynamic> json) =>
    MealMedicationAdd(
      code: (json['code'] as num).toInt(),
      medicationId: (json['medicationId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MealMedicationAddToJson(MealMedicationAdd instance) =>
    <String, dynamic>{
      'code': instance.code,
      'medicationId': instance.medicationId,
    };
