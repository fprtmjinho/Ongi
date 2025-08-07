// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'add_new_meal.g.dart';

@JsonSerializable()
class AddNewMeal extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String meal_type;
  final String meal_time;
  ////////////////////////////////////////////////////////////////////////////

  AddNewMeal({
    required this.meal_type,
    required this.meal_time,
  });
  factory AddNewMeal.fromJson(Map<String, dynamic> json) => _$AddNewMealFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$AddNewMealToJson(this);
}