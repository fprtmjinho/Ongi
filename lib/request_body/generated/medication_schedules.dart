// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'medication_schedules.g.dart';

@JsonSerializable()
class MedicationSchedules extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final bool isTaken;
  final String reason;
  final int remindAfterMinutes;
  ////////////////////////////////////////////////////////////////////////////

  MedicationSchedules({
    required this.isTaken,
    required this.reason,
    required this.remindAfterMinutes,
  });
  factory MedicationSchedules.fromJson(Map<String, dynamic> json) => _$MedicationSchedulesFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MedicationSchedulesToJson(this);
}