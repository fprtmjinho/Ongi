// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_month_user_schedule.g.dart';

@JsonSerializable()
class GetMonthUserSchedule extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  GetMonthUserSchedule({
    required super.code,
    required this.data,
  });
  factory GetMonthUserSchedule.fromJson(Map<String, dynamic> json) => _$GetMonthUserScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetMonthUserScheduleToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final List<String>? notTakenMedicationDates;
  final List<String>? notTakenMealDates;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.notTakenMedicationDates,
    required this.notTakenMealDates,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}