// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_sms.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendSms _$SendSmsFromJson(Map<String, dynamic> json) =>
    SendSms(code: (json['code'] as num).toInt(), data: json['data'] as String?);

Map<String, dynamic> _$SendSmsToJson(SendSms instance) => <String, dynamic>{
  'code': instance.code,
  'data': instance.data,
};
