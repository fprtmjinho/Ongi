// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUp _$SignUpFromJson(Map<String, dynamic> json) => SignUp(
  loginId: json['loginId'] as String,
  password: json['password'] as String,
  guardianName: json['guardianName'] as String,
  guardianPhone: json['guardianPhone'] as String,
  seniorName: json['seniorName'] as String,
  seniorAge: (json['seniorAge'] as num).toInt(),
  seniorPhone: json['seniorPhone'] as String,
  relation: json['relation'] as String,
  ignoreCnt: (json['ignoreCnt'] as num).toInt(),
  alertMax: json['alertMax'] as String,
  pushAgreement: json['pushAgreement'] as bool,
  voiceAgreement: json['voiceAgreement'] as bool,
  backgroundAgreement: json['backgroundAgreement'] as bool,
);

Map<String, dynamic> _$SignUpToJson(SignUp instance) => <String, dynamic>{
  'loginId': instance.loginId,
  'password': instance.password,
  'guardianName': instance.guardianName,
  'guardianPhone': instance.guardianPhone,
  'seniorName': instance.seniorName,
  'seniorAge': instance.seniorAge,
  'seniorPhone': instance.seniorPhone,
  'relation': instance.relation,
  'ignoreCnt': instance.ignoreCnt,
  'alertMax': instance.alertMax,
  'pushAgreement': instance.pushAgreement,
  'voiceAgreement': instance.voiceAgreement,
  'backgroundAgreement': instance.backgroundAgreement,
};
