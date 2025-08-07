// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'add_new_meal.g.dart';

@JsonSerializable()
class AddNewMeal extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final int? mealId;
  final String? message;
  ////////////////////////////////////////////////////////////////////////////

  AddNewMeal({
    required super.code,
    required this.mealId,
    required this.message,
  });
  factory AddNewMeal.fromJson(Map<String, dynamic> json) => _$AddNewMealFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$AddNewMealToJson(this);
}