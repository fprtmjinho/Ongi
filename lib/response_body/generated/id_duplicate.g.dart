// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'id_duplicate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdDuplicate _$IdDuplicateFromJson(Map<String, dynamic> json) => IdDuplicate(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : Result.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$IdDuplicateToJson(IdDuplicate instance) =>
    <String, dynamic>{'code': instance.code, 'data': instance.data};

Result _$ResultFromJson(Map<String, dynamic> json) =>
    Result(isDuplicate: json['isDuplicate'] as bool?);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'isDuplicate': instance.isDuplicate,
};
