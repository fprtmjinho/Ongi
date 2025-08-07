// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_sms_code.g.dart';

@JsonSerializable()
class CheckSmsCode extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String phoneNumber;
  final String code;
  ////////////////////////////////////////////////////////////////////////////

  CheckSmsCode({
    required this.phoneNumber,
    required this.code,
  });
  factory CheckSmsCode.fromJson(Map<String, dynamic> json) => _$CheckSmsCodeFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$CheckSmsCodeToJson(this);
}