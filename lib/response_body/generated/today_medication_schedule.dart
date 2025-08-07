// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'today_medication_schedule.g.dart';

@JsonSerializable()
class TodayMedicationSchedule extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<MedicationResponse>? userMedicationScheduleList;
  final String? intakeTiming;
  final List<String>? mealTypeList;
  final int? remindAfterMinutes;
  ////////////////////////////////////////////////////////////////////////////

  TodayMedicationSchedule({
    required super.code,
    required this.userMedicationScheduleList,
    required this.intakeTiming,
    required this.mealTypeList,
    required this.remindAfterMinutes,
  });
  factory TodayMedicationSchedule.fromJson(Map<String, dynamic> json) => _$TodayMedicationScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TodayMedicationScheduleToJson(this);
}

@JsonSerializable()
class MedicationResponse {
  ////////////////////////////////////////////////////////////////////////////
  final int? scheduleId;
  final String? checkDate;
  final String? medicationName;
  final List<MedicationTimeResponse>? medicationTime;
  final bool? isTaken;
  ////////////////////////////////////////////////////////////////////////////

  MedicationResponse({
    required this.scheduleId,
    required this.checkDate,
    required this.medicationName,
    required this.medicationTime,
    required this.isTaken,
  });
  factory MedicationResponse.fromJson(Map<String, dynamic> json) => _$MedicationResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MedicationResponseToJson(this);
}

@JsonSerializable()
class MedicationTimeResponse {
  ////////////////////////////////////////////////////////////////////////////
  final int? hour;
  final int? minute;
  final int? second;
  final int? nano;
  ////////////////////////////////////////////////////////////////////////////

  MedicationTimeResponse({
    required this.hour,
    required this.minute,
    required this.second,
    required this.nano,
  });
  factory MedicationTimeResponse.fromJson(Map<String, dynamic> json) => _$MedicationTimeResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MedicationTimeResponseToJson(this);
}