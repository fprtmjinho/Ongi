// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'send_sms.g.dart';

@JsonSerializable()
class SendSms extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String phoneNumber;
  ////////////////////////////////////////////////////////////////////////////

  SendSms({
    required this.phoneNumber,
  });
  factory SendSms.fromJson(Map<String, dynamic> json) => _$SendSmsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SendSmsToJson(this);
}