// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'deny_notification.g.dart';

@JsonSerializable()
class DenyNotification extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String reason;
  ////////////////////////////////////////////////////////////////////////////

  DenyNotification({
    required this.reason,
  });
  factory DenyNotification.fromJson(Map<String, dynamic> json) => _$DenyNotificationFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$DenyNotificationToJson(this);
}