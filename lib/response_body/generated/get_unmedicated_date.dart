// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_unmedicated_date.g.dart';

@JsonSerializable()
class GetUnmedicatedDate extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final String? notTakenMedicationDates;
  ////////////////////////////////////////////////////////////////////////////

  GetUnmedicatedDate({
    required super.code,
    required this.notTakenMedicationDates,
  });
  factory GetUnmedicatedDate.fromJson(Map<String, dynamic> json) => _$GetUnmedicatedDateFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetUnmedicatedDateToJson(this);
}