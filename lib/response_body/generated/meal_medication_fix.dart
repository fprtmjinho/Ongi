// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'meal_medication_fix.g.dart';

@JsonSerializable()
class MealMedicationFix extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  MealMedicationFix({
    required super.code,
  });
  factory MealMedicationFix.fromJson(Map<String, dynamic> json) => _$MealMedicationFixFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MealMedicationFixToJson(this);
}