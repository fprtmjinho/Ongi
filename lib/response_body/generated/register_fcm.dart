// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'register_fcm.g.dart';

@JsonSerializable()
class RegisterFcm extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  RegisterFcm({
    required super.code,
  });
  factory RegisterFcm.fromJson(Map<String, dynamic> json) => _$RegisterFcmFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RegisterFcmToJson(this);
}