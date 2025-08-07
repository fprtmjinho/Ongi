// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'send_sms.g.dart';

@JsonSerializable()
class SendSms extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final String? data;
  ////////////////////////////////////////////////////////////////////////////

  SendSms({
    required super.code,
    required this.data,
  });
  factory SendSms.fromJson(Map<String, dynamic> json) => _$SendSmsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SendSmsToJson(this);
}