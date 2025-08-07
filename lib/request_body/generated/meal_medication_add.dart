// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'meal_medication_add.g.dart';

@JsonSerializable()
class MealMedicationAdd extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String medicationName;
  final String intakeTiming;
  final List<String> mealTypeList;
  final int remindAfterMinutes;
  ////////////////////////////////////////////////////////////////////////////

  MealMedicationAdd({
    required this.medicationName,
    required this.intakeTiming,
    required this.mealTypeList,
    required this.remindAfterMinutes,
  });
  factory MealMedicationAdd.fromJson(Map<String, dynamic> json) => _$MealMedicationAddFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MealMedicationAddToJson(this);
}