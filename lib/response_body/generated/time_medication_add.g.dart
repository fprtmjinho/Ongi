// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_medication_add.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TimeMedicationAdd _$TimeMedicationAddFromJson(Map<String, dynamic> json) =>
    TimeMedicationAdd(
      code: (json['code'] as num).toInt(),
      medicationId: (json['medicationId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TimeMedicationAddToJson(TimeMedicationAdd instance) =>
    <String, dynamic>{
      'code': instance.code,
      'medicationId': instance.medicationId,
    };
