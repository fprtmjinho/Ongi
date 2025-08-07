// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'find_id.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FindId _$FindIdFromJson(Map<String, dynamic> json) => FindId(
  code: (json['code'] as num).toInt(),
  loginId: json['loginId'] as String?,
);

Map<String, dynamic> _$FindIdToJson(FindId instance) => <String, dynamic>{
  'code': instance.code,
  'loginId': instance.loginId,
};
