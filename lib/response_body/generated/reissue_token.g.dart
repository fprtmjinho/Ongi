// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reissue_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReissueToken _$ReissueTokenFromJson(Map<String, dynamic> json) => ReissueToken(
  code: (json['code'] as num).toInt(),
  newAccessToken: json['newAccessToken'] as String?,
);

Map<String, dynamic> _$ReissueTokenToJson(ReissueToken instance) =>
    <String, dynamic>{
      'code': instance.code,
      'newAccessToken': instance.newAccessToken,
    };
