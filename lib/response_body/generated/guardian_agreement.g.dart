// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guardian_agreement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuardianAgreement _$GuardianAgreementFromJson(Map<String, dynamic> json) =>
    GuardianAgreement(
      code: (json['code'] as num).toInt(),
      data: json['data'] as String?,
    );

Map<String, dynamic> _$GuardianAgreementToJson(GuardianAgreement instance) =>
    <String, dynamic>{'code': instance.code, 'data': instance.data};
