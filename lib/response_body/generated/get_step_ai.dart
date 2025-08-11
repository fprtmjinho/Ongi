// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_step_ai.g.dart';

@JsonSerializable()
class GetStepAi extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  GetStepAi({
    required super.code,
    required this.data,
  });
  factory GetStepAi.fromJson(Map<String, dynamic> json) => _$GetStepAiFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetStepAiToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final String? walksChange;
  final int? yesterdayWalks;
  final int? todayWalks;
  final int? yesterdayDistanceKm;
  final int? todayDistanceKm;
  final String? trend3days;
  final String? recommendedTime;
  final bool? recommendWalk;
  final String? comment;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.walksChange,
    required this.yesterdayWalks,
    required this.todayWalks,
    required this.yesterdayDistanceKm,
    required this.todayDistanceKm,
    required this.trend3days,
    required this.recommendedTime,
    required this.recommendWalk,
    required this.comment,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}