// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_user_medication.g.dart';

@JsonSerializable()
class GetUserMedication extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<MedicationResponse>? userMedicationList;
  final String? intakeTiming;
  final List<String>? mealTypeList;
  final int? remindAfterMinutes;
  ////////////////////////////////////////////////////////////////////////////

  GetUserMedication({
    required super.code,
    required this.userMedicationList,
    required this.intakeTiming,
    required this.mealTypeList,
    required this.remindAfterMinutes,
  });
  factory GetUserMedication.fromJson(Map<String, dynamic> json) => _$GetUserMedicationFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetUserMedicationToJson(this);
}

@JsonSerializable()
class MedicationResponse {
  ////////////////////////////////////////////////////////////////////////////
  final int? id;
  final String? medicationName;
  final String? type;
  final List<String>? timeList;
  ////////////////////////////////////////////////////////////////////////////

  MedicationResponse({
    required this.id,
    required this.medicationName,
    required this.type,
    required this.timeList,
  });
  factory MedicationResponse.fromJson(Map<String, dynamic> json) => _$MedicationResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MedicationResponseToJson(this);
}