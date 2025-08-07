// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_schedules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedicationSchedules _$MedicationSchedulesFromJson(Map<String, dynamic> json) =>
    MedicationSchedules(
      isTaken: json['isTaken'] as bool,
      reason: json['reason'] as String,
      remindAfterMinutes: (json['remindAfterMinutes'] as num).toInt(),
    );

Map<String, dynamic> _$MedicationSchedulesToJson(
  MedicationSchedules instance,
) => <String, dynamic>{
  'isTaken': instance.isTaken,
  'reason': instance.reason,
  'remindAfterMinutes': instance.remindAfterMinutes,
};
