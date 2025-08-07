// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_unmedicated_date.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUnmedicatedDate _$GetUnmedicatedDateFromJson(Map<String, dynamic> json) =>
    GetUnmedicatedDate(
      code: (json['code'] as num).toInt(),
      notTakenMedicationDates: json['notTakenMedicationDates'] as String?,
    );

Map<String, dynamic> _$GetUnmedicatedDateToJson(GetUnmedicatedDate instance) =>
    <String, dynamic>{
      'code': instance.code,
      'notTakenMedicationDates': instance.notTakenMedicationDates,
    };
