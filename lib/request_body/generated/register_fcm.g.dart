// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_fcm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterFcm _$RegisterFcmFromJson(Map<String, dynamic> json) => RegisterFcm(
  token: json['token'] as String,
  platform: json['platform'] as String,
  deviceId: json['deviceId'] as String,
);

Map<String, dynamic> _$RegisterFcmToJson(RegisterFcm instance) =>
    <String, dynamic>{
      'token': instance.token,
      'platform': instance.platform,
      'deviceId': instance.deviceId,
    };
