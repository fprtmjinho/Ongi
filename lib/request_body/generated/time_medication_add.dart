// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'time_medication_add.g.dart';

@JsonSerializable()
class TimeMedicationAdd extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String medicationName;
  final List<String> timeList;
  final int remindAfterMinutes;
  ////////////////////////////////////////////////////////////////////////////

  TimeMedicationAdd({
    required this.medicationName,
    required this.timeList,
    required this.remindAfterMinutes,
  });
  factory TimeMedicationAdd.fromJson(Map<String, dynamic> json) => _$TimeMedicationAddFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TimeMedicationAddToJson(this);
}