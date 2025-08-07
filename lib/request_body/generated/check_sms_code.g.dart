// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_sms_code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckSmsCode _$CheckSmsCodeFromJson(Map<String, dynamic> json) => CheckSmsCode(
  phoneNumber: json['phoneNumber'] as String,
  code: json['code'] as String,
);

Map<String, dynamic> _$CheckSmsCodeToJson(CheckSmsCode instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'code': instance.code,
    };
