// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'meal_time.g.dart';

@JsonSerializable()
class MealTime {
  ////////////////////////////////////////////////////////////////////////////
  final String? hour;
  final String? minute;
  final String? second;
  final String? nano;
  ////////////////////////////////////////////////////////////////////////////

  MealTime({
    required this.hour,
    required this.minute,
    required this.second,
    required this.nano,
  });
  factory MealTime.fromJson(Map<String, dynamic> json) => _$MealTimeFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MealTimeToJson(this);
}