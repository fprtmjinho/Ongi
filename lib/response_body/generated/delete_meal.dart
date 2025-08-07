// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'delete_meal.g.dart';

@JsonSerializable()
class DeleteMeal extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  DeleteMeal({
    required super.code,
  });
  factory DeleteMeal.fromJson(Map<String, dynamic> json) => _$DeleteMealFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$DeleteMealToJson(this);
}