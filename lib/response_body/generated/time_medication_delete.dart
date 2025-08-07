// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'time_medication_delete.g.dart';

@JsonSerializable()
class TimeMedicationDelete extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  TimeMedicationDelete({
    required super.code,
  });
  factory TimeMedicationDelete.fromJson(Map<String, dynamic> json) => _$TimeMedicationDeleteFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TimeMedicationDeleteToJson(this);
}