// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'confirm_notification.g.dart';

@JsonSerializable()
class ConfirmNotification extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  ConfirmNotification({
    required super.code,
    required this.data,
  });
  factory ConfirmNotification.fromJson(Map<String, dynamic> json) => _$ConfirmNotificationFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ConfirmNotificationToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final int? scheduleId;
  final String? type;
  final DateTime? date;
  final String? time;
  final bool? done;
  final String? title;
  final int? currentIgnoreCnt;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.scheduleId,
    required this.type,
    required this.date,
    required this.time,
    required this.done,
    required this.title,
    required this.currentIgnoreCnt,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}