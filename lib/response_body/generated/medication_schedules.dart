// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'medication_schedules.g.dart';

@JsonSerializable()
class MedicationSchedules extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final bool? isTaken;
  final String? message;
  final int? scheduleId;
  ////////////////////////////////////////////////////////////////////////////

  MedicationSchedules({
    required super.code,
    required this.isTaken,
    required this.message,
    required this.scheduleId,
  });
  factory MedicationSchedules.fromJson(Map<String, dynamic> json) => _$MedicationSchedulesFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MedicationSchedulesToJson(this);
}