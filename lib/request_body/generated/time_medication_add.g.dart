// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_medication_add.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TimeMedicationAdd _$TimeMedicationAddFromJson(Map<String, dynamic> json) =>
    TimeMedicationAdd(
      medicationName: json['medicationName'] as String,
      timeList: (json['timeList'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      remindAfterMinutes: (json['remindAfterMinutes'] as num).toInt(),
    );

Map<String, dynamic> _$TimeMedicationAddToJson(TimeMedicationAdd instance) =>
    <String, dynamic>{
      'medicationName': instance.medicationName,
      'timeList': instance.timeList,
      'remindAfterMinutes': instance.remindAfterMinutes,
    };
