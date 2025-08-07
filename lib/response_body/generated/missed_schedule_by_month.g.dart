// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'missed_schedule_by_month.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MissedScheduleByMonth _$MissedScheduleByMonthFromJson(
  Map<String, dynamic> json,
) => MissedScheduleByMonth(
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map(
        (e) => CalendarDayStatusResponse.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$MissedScheduleByMonthToJson(
  MissedScheduleByMonth instance,
) => <String, dynamic>{'code': instance.code, 'data': instance.data};

CalendarDayStatusResponse _$CalendarDayStatusResponseFromJson(
  Map<String, dynamic> json,
) => CalendarDayStatusResponse(
  date: json['date'] as String?,
  mealMissed: json['mealMissed'] as bool?,
  medicationMissed: json['medicationMissed'] as bool?,
);

Map<String, dynamic> _$CalendarDayStatusResponseToJson(
  CalendarDayStatusResponse instance,
) => <String, dynamic>{
  'date': instance.date,
  'mealMissed': instance.mealMissed,
  'medicationMissed': instance.medicationMissed,
};
