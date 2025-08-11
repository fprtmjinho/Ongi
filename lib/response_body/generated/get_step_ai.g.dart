// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_step_ai.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetStepAi _$GetStepAiFromJson(Map<String, dynamic> json) => GetStepAi(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : Result.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetStepAiToJson(GetStepAi instance) => <String, dynamic>{
  'code': instance.code,
  'data': instance.data,
};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  walksChange: json['walksChange'] as String?,
  yesterdayWalks: (json['yesterdayWalks'] as num?)?.toInt(),
  todayWalks: (json['todayWalks'] as num?)?.toInt(),
  yesterdayDistanceKm: (json['yesterdayDistanceKm'] as num?)?.toInt(),
  todayDistanceKm: (json['todayDistanceKm'] as num?)?.toInt(),
  trend3days: json['trend3days'] as String?,
  recommendedTime: json['recommendedTime'] as String?,
  recommendWalk: json['recommendWalk'] as bool?,
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'walksChange': instance.walksChange,
  'yesterdayWalks': instance.yesterdayWalks,
  'todayWalks': instance.todayWalks,
  'yesterdayDistanceKm': instance.yesterdayDistanceKm,
  'todayDistanceKm': instance.todayDistanceKm,
  'trend3days': instance.trend3days,
  'recommendedTime': instance.recommendedTime,
  'recommendWalk': instance.recommendWalk,
  'comment': instance.comment,
};
