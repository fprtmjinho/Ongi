// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'confirm_and_next_schedule.g.dart';

@JsonSerializable()
class ConfirmAndNextSchedule extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final List<UpcomingScheduleResponse>? data;
  final bool? done;
  final String? title;
  final int? currentIgnoreCnt;
  ////////////////////////////////////////////////////////////////////////////

  ConfirmAndNextSchedule({
    required super.code,
    required this.data,
    required this.done,
    required this.title,
    required this.currentIgnoreCnt,
  });
  factory ConfirmAndNextSchedule.fromJson(Map<String, dynamic> json) => _$ConfirmAndNextScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ConfirmAndNextScheduleToJson(this);
}

@JsonSerializable()
class UpcomingScheduleResponse {
  ////////////////////////////////////////////////////////////////////////////
  final int? scheduleId;
  final String? type;
  final String? date;
  final List<LocalTime>? time;
  ////////////////////////////////////////////////////////////////////////////

  UpcomingScheduleResponse({
    required this.scheduleId,
    required this.type,
    required this.date,
    required this.time,
  });
  factory UpcomingScheduleResponse.fromJson(Map<String, dynamic> json) => _$UpcomingScheduleResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UpcomingScheduleResponseToJson(this);
}

@JsonSerializable()
class LocalTime {
  ////////////////////////////////////////////////////////////////////////////
  final int? hour;
  final int? minute;
  final int? second;
  final int? nano;
  ////////////////////////////////////////////////////////////////////////////

  LocalTime({
    required this.hour,
    required this.minute,
    required this.second,
    required this.nano,
  });
  factory LocalTime.fromJson(Map<String, dynamic> json) => _$LocalTimeFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LocalTimeToJson(this);
}