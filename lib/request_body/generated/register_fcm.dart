// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_fcm.g.dart';

@JsonSerializable()
class RegisterFcm extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String token;
  final String platform;
  final String deviceId;
  ////////////////////////////////////////////////////////////////////////////

  RegisterFcm({
    required this.token,
    required this.platform,
    required this.deviceId,
  });
  factory RegisterFcm.fromJson(Map<String, dynamic> json) => _$RegisterFcmFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$RegisterFcmToJson(this);
}