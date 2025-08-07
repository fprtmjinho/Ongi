// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'subscribe_push_token.g.dart';

@JsonSerializable()
class SubscribePushToken extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  SubscribePushToken({
    required super.code,
  });
  factory SubscribePushToken.fromJson(Map<String, dynamic> json) => _$SubscribePushTokenFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SubscribePushTokenToJson(this);
}