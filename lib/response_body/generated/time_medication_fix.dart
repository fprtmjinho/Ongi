// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'time_medication_fix.g.dart';

@JsonSerializable()
class TimeMedicationFix extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  TimeMedicationFix({
    required super.code,
  });
  factory TimeMedicationFix.fromJson(Map<String, dynamic> json) => _$TimeMedicationFixFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TimeMedicationFixToJson(this);
}