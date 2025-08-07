// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUp _$SignUpFromJson(Map<String, dynamic> json) => SignUp(
  code: (json['code'] as num).toInt(),
  userId: (json['userId'] as num?)?.toInt(),
  loginId: json['loginId'] as String?,
);

Map<String, dynamic> _$SignUpToJson(SignUp instance) => <String, dynamic>{
  'code': instance.code,
  'userId': instance.userId,
  'loginId': instance.loginId,
};
