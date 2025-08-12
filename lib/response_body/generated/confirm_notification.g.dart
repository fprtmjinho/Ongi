// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfirmNotification _$ConfirmNotificationFromJson(Map<String, dynamic> json) =>
    ConfirmNotification(
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : Result.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConfirmNotificationToJson(
  ConfirmNotification instance,
) => <String, dynamic>{'code': instance.code, 'data': instance.data};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  scheduleId: (json['scheduleId'] as num?)?.toInt(),
  type: json['type'] as String?,
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  time: json['time'] as String?,
  done: json['done'] as bool?,
  title: json['title'] as String?,
  currentIgnoreCnt: (json['currentIgnoreCnt'] as num?)?.toInt(),
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'scheduleId': instance.scheduleId,
  'type': instance.type,
  'date': instance.date?.toIso8601String(),
  'time': instance.time,
  'done': instance.done,
  'title': instance.title,
  'currentIgnoreCnt': instance.currentIgnoreCnt,
};
