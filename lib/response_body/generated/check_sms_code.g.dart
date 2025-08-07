// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_sms_code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckSmsCode _$CheckSmsCodeFromJson(Map<String, dynamic> json) => CheckSmsCode(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : Result.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CheckSmsCodeToJson(CheckSmsCode instance) =>
    <String, dynamic>{'code': instance.code, 'data': instance.data};

Result _$ResultFromJson(Map<String, dynamic> json) =>
    Result(isVerified: json['isVerified'] as bool?);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'isVerified': instance.isVerified,
};
