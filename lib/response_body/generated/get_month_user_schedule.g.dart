// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_month_user_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMonthUserSchedule _$GetMonthUserScheduleFromJson(
  Map<String, dynamic> json,
) => GetMonthUserSchedule(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : Result.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetMonthUserScheduleToJson(
  GetMonthUserSchedule instance,
) => <String, dynamic>{'code': instance.code, 'data': instance.data};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  notTakenMedicationDates: (json['notTakenMedicationDates'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  notTakenMealDates: (json['notTakenMealDates'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'notTakenMedicationDates': instance.notTakenMedicationDates,
  'notTakenMealDates': instance.notTakenMealDates,
};
