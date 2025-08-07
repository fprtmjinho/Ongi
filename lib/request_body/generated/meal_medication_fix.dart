// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'meal_medication_fix.g.dart';

@JsonSerializable()
class MealMedicationFix extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String medicationName;
  final String intakeTiming;
  final List<String> mealTypes;
  final int remindAfterMinutes;
  final int medicationScheduleId;
  ////////////////////////////////////////////////////////////////////////////

  MealMedicationFix({
    required this.medicationName,
    required this.intakeTiming,
    required this.mealTypes,
    required this.remindAfterMinutes,
    required this.medicationScheduleId,
  });
  factory MealMedicationFix.fromJson(Map<String, dynamic> json) => _$MealMedicationFixFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MealMedicationFixToJson(this);
}