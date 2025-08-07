// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_voice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetVoice _$GetVoiceFromJson(Map<String, dynamic> json) => GetVoice(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : Result.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetVoiceToJson(GetVoice instance) => <String, dynamic>{
  'code': instance.code,
  'data': instance.data,
};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  mealVoiceList: (json['mealVoiceList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  medicationVoiceList: (json['medicationVoiceList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'mealVoiceList': instance.mealVoiceList,
  'medicationVoiceList': instance.medicationVoiceList,
};
