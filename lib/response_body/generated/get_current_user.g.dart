// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_current_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCurrentUser _$GetCurrentUserFromJson(Map<String, dynamic> json) =>
    GetCurrentUser(
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : Result.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetCurrentUserToJson(GetCurrentUser instance) =>
    <String, dynamic>{'code': instance.code, 'data': instance.data};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  id: (json['id'] as num?)?.toInt(),
  loginId: json['loginId'] as String?,
  guardianName: json['guardianName'] as String?,
  seniorName: json['seniorName'] as String?,
  isSenior: json['isSenior'] as bool?,
  isGuardianServiceAgreed: json['isGuardianServiceAgreed'] as bool?,
  isSeniorServiceAgreed: json['isSeniorServiceAgreed'] as bool?,
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'id': instance.id,
  'loginId': instance.loginId,
  'guardianName': instance.guardianName,
  'seniorName': instance.seniorName,
  'isSenior': instance.isSenior,
  'isGuardianServiceAgreed': instance.isGuardianServiceAgreed,
  'isSeniorServiceAgreed': instance.isSeniorServiceAgreed,
};
