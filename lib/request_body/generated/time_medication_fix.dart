// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'time_medication_fix.g.dart';

@JsonSerializable()
class TimeMedicationFix extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String medicationName;
  final String time;
  final int medicationScheduleId;
  ////////////////////////////////////////////////////////////////////////////

  TimeMedicationFix({
    required this.medicationName,
    required this.time,
    required this.medicationScheduleId,
  });
  factory TimeMedicationFix.fromJson(Map<String, dynamic> json) => _$TimeMedicationFixFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TimeMedicationFixToJson(this);
}