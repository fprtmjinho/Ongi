// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'set_meal_status.g.dart';

@JsonSerializable()
class SetMealStatus extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final String? data;
  ////////////////////////////////////////////////////////////////////////////

  SetMealStatus({
    required super.code,
    required this.data,
  });
  factory SetMealStatus.fromJson(Map<String, dynamic> json) => _$SetMealStatusFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SetMealStatusToJson(this);
}