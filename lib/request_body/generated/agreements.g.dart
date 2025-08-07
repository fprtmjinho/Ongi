// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agreements.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Agreements _$AgreementsFromJson(Map<String, dynamic> json) => Agreements(
  agreeToPersonal: json['agreeToPersonal'] as bool,
  agreeToVoice: json['agreeToVoice'] as bool,
  agreeToBackground: json['agreeToBackground'] as bool,
  agreeToAll: json['agreeToAll'] as bool,
);

Map<String, dynamic> _$AgreementsToJson(Agreements instance) =>
    <String, dynamic>{
      'agreeToPersonal': instance.agreeToPersonal,
      'agreeToVoice': instance.agreeToVoice,
      'agreeToBackground': instance.agreeToBackground,
      'agreeToAll': instance.agreeToAll,
    };
