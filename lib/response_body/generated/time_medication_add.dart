// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'time_medication_add.g.dart';

@JsonSerializable()
class TimeMedicationAdd extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final int? medicationId;
  ////////////////////////////////////////////////////////////////////////////

  TimeMedicationAdd({
    required super.code,
    required this.medicationId,
  });
  factory TimeMedicationAdd.fromJson(Map<String, dynamic> json) => _$TimeMedicationAddFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TimeMedicationAddToJson(this);
}