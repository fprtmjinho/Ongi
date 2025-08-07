// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_medication_fix.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TimeMedicationFix _$TimeMedicationFixFromJson(Map<String, dynamic> json) =>
    TimeMedicationFix(
      medicationName: json['medicationName'] as String,
      time: json['time'] as String,
      medicationScheduleId: (json['medicationScheduleId'] as num).toInt(),
    );

Map<String, dynamic> _$TimeMedicationFixToJson(TimeMedicationFix instance) =>
    <String, dynamic>{
      'medicationName': instance.medicationName,
      'time': instance.time,
      'medicationScheduleId': instance.medicationScheduleId,
    };
