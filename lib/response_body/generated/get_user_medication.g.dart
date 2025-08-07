// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_medication.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserMedication _$GetUserMedicationFromJson(Map<String, dynamic> json) =>
    GetUserMedication(
      code: (json['code'] as num).toInt(),
      userMedicationList: (json['userMedicationList'] as List<dynamic>?)
          ?.map((e) => MedicationResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      intakeTiming: json['intakeTiming'] as String?,
      mealTypeList: (json['mealTypeList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      remindAfterMinutes: (json['remindAfterMinutes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GetUserMedicationToJson(GetUserMedication instance) =>
    <String, dynamic>{
      'code': instance.code,
      'userMedicationList': instance.userMedicationList,
      'intakeTiming': instance.intakeTiming,
      'mealTypeList': instance.mealTypeList,
      'remindAfterMinutes': instance.remindAfterMinutes,
    };

MedicationResponse _$MedicationResponseFromJson(Map<String, dynamic> json) =>
    MedicationResponse(
      id: (json['id'] as num?)?.toInt(),
      medicationName: json['medicationName'] as String?,
      type: json['type'] as String?,
      timeList: (json['timeList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$MedicationResponseToJson(MedicationResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'medicationName': instance.medicationName,
      'type': instance.type,
      'timeList': instance.timeList,
    };
