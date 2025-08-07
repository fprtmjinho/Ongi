// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'check_sms_code.g.dart';

@JsonSerializable()
class CheckSmsCode extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  CheckSmsCode({
    required super.code,
    required this.data,
  });
  factory CheckSmsCode.fromJson(Map<String, dynamic> json) => _$CheckSmsCodeFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$CheckSmsCodeToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final bool? isVerified;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.isVerified,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}