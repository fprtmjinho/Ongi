// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deny_and_next_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DenyAndNextSchedule _$DenyAndNextScheduleFromJson(Map<String, dynamic> json) =>
    DenyAndNextSchedule(
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map(
            (e) => UpcomingScheduleResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      done: json['done'] as bool?,
      title: json['title'] as String?,
      currentIgnoreCnt: (json['currentIgnoreCnt'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DenyAndNextScheduleToJson(
  DenyAndNextSchedule instance,
) => <String, dynamic>{
  'code': instance.code,
  'data': instance.data,
  'done': instance.done,
  'title': instance.title,
  'currentIgnoreCnt': instance.currentIgnoreCnt,
};

UpcomingScheduleResponse _$UpcomingScheduleResponseFromJson(
  Map<String, dynamic> json,
) => UpcomingScheduleResponse(
  scheduleId: (json['scheduleId'] as num?)?.toInt(),
  type: json['type'] as String?,
  date: json['date'] as String?,
  time: (json['time'] as List<dynamic>?)
      ?.map((e) => LocalTime.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UpcomingScheduleResponseToJson(
  UpcomingScheduleResponse instance,
) => <String, dynamic>{
  'scheduleId': instance.scheduleId,
  'type': instance.type,
  'date': instance.date,
  'time': instance.time,
};

LocalTime _$LocalTimeFromJson(Map<String, dynamic> json) => LocalTime(
  hour: (json['hour'] as num?)?.toInt(),
  minute: (json['minute'] as num?)?.toInt(),
  second: (json['second'] as num?)?.toInt(),
  nano: (json['nano'] as num?)?.toInt(),
);

Map<String, dynamic> _$LocalTimeToJson(LocalTime instance) => <String, dynamic>{
  'hour': instance.hour,
  'minute': instance.minute,
  'second': instance.second,
  'nano': instance.nano,
};
