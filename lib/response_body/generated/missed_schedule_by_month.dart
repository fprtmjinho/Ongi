// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'missed_schedule_by_month.g.dart';

@JsonSerializable()
class MissedScheduleByMonth extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<CalendarDayStatusResponse>? data;
  ////////////////////////////////////////////////////////////////////////////

  MissedScheduleByMonth({
    required super.code,
    required this.data,
  });
  factory MissedScheduleByMonth.fromJson(Map<String, dynamic> json) => _$MissedScheduleByMonthFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$MissedScheduleByMonthToJson(this);
}

@JsonSerializable()
class CalendarDayStatusResponse {
  ////////////////////////////////////////////////////////////////////////////
  final String? date;
  final bool? mealMissed;
  final bool? medicationMissed;
  ////////////////////////////////////////////////////////////////////////////

  CalendarDayStatusResponse({
    required this.date,
    required this.mealMissed,
    required this.medicationMissed,
  });
  factory CalendarDayStatusResponse.fromJson(Map<String, dynamic> json) => _$CalendarDayStatusResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$CalendarDayStatusResponseToJson(this);
}