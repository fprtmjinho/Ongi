// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Login _$LoginFromJson(Map<String, dynamic> json) => Login(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : Result.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LoginToJson(Login instance) => <String, dynamic>{
  'code': instance.code,
  'data': instance.data,
};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  accessToken: json['accessToken'] as String?,
  refreshToken: json['refreshToken'] as String?,
  mode: json['mode'] as String?,
  mealVoiceList: (json['mealVoiceList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  medicationVoiceList: (json['medicationVoiceList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  isServiceAgreed: json['isServiceAgreed'] as bool?,
  guardianName: json['guardianName'] as String?,
  seniorName: json['seniorName'] as String?,
  alertMax: json['alertMax'] as String?,
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
  'mode': instance.mode,
  'mealVoiceList': instance.mealVoiceList,
  'medicationVoiceList': instance.medicationVoiceList,
  'isServiceAgreed': instance.isServiceAgreed,
  'guardianName': instance.guardianName,
  'seniorName': instance.seniorName,
  'alertMax': instance.alertMax,
};
