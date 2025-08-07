// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_schedules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedicationSchedules _$MedicationSchedulesFromJson(Map<String, dynamic> json) =>
    MedicationSchedules(
      code: (json['code'] as num).toInt(),
      isTaken: json['isTaken'] as bool?,
      message: json['message'] as String?,
      scheduleId: (json['scheduleId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MedicationSchedulesToJson(
  MedicationSchedules instance,
) => <String, dynamic>{
  'code': instance.code,
  'isTaken': instance.isTaken,
  'message': instance.message,
  'scheduleId': instance.scheduleId,
};
