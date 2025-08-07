// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'meal_medication_add.g.dart';

@JsonSerializable()
class MealMedicationAdd extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final int? medicationId;
  ////////////////////////////////////////////////////////////////////////////

  MealMedicationAdd({
    required super.code,
    required this.medicationId,
  });
  factory MealMedicationAdd.fromJson(Map<String, dynamic> json) => _$MealMedicationAddFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MealMedicationAddToJson(this);
}