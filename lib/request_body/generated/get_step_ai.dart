// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_step_ai.g.dart';

@JsonSerializable()
class GetStepAi extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final int todayWalkCount;
  ////////////////////////////////////////////////////////////////////////////

  GetStepAi({
    required this.todayWalkCount,
  });
  factory GetStepAi.fromJson(Map<String, dynamic> json) => _$GetStepAiFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetStepAiToJson(this);
}