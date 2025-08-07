// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_month_user_schedule.g.dart';

@JsonSerializable()
class GetMonthUserSchedule extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String date;
  ////////////////////////////////////////////////////////////////////////////

  GetMonthUserSchedule({
    required this.date,
  });
  factory GetMonthUserSchedule.fromJson(Map<String, dynamic> json) => _$GetMonthUserScheduleFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetMonthUserScheduleToJson(this);
}