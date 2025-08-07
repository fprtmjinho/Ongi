// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_medication_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TodayMedicationSchedule _$TodayMedicationScheduleFromJson(
  Map<String, dynamic> json,
) => TodayMedicationSchedule(
  code: (json['code'] as num).toInt(),
  userMedicationScheduleList:
      (json['userMedicationScheduleList'] as List<dynamic>?)
          ?.map((e) => MedicationResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
  intakeTiming: json['intakeTiming'] as String?,
  mealTypeList: (json['mealTypeList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  remindAfterMinutes: (json['remindAfterMinutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$TodayMedicationScheduleToJson(
  TodayMedicationSchedule instance,
) => <String, dynamic>{
  'code': instance.code,
  'userMedicationScheduleList': instance.userMedicationScheduleList,
  'intakeTiming': instance.intakeTiming,
  'mealTypeList': instance.mealTypeList,
  'remindAfterMinutes': instance.remindAfterMinutes,
};

MedicationResponse _$MedicationResponseFromJson(Map<String, dynamic> json) =>
    MedicationResponse(
      scheduleId: (json['scheduleId'] as num?)?.toInt(),
      checkDate: json['checkDate'] as String?,
      medicationName: json['medicationName'] as String?,
      medicationTime: (json['medicationTime'] as List<dynamic>?)
          ?.map(
            (e) => MedicationTimeResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      isTaken: json['isTaken'] as bool?,
    );

Map<String, dynamic> _$MedicationResponseToJson(MedicationResponse instance) =>
    <String, dynamic>{
      'scheduleId': instance.scheduleId,
      'checkDate': instance.checkDate,
      'medicationName': instance.medicationName,
      'medicationTime': instance.medicationTime,
      'isTaken': instance.isTaken,
    };

MedicationTimeResponse _$MedicationTimeResponseFromJson(
  Map<String, dynamic> json,
) => MedicationTimeResponse(
  hour: (json['hour'] as num?)?.toInt(),
  minute: (json['minute'] as num?)?.toInt(),
  second: (json['second'] as num?)?.toInt(),
  nano: (json['nano'] as num?)?.toInt(),
);

Map<String, dynamic> _$MedicationTimeResponseToJson(
  MedicationTimeResponse instance,
) => <String, dynamic>{
  'hour': instance.hour,
  'minute': instance.minute,
  'second': instance.second,
  'nano': instance.nano,
};
