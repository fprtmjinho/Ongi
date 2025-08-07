// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_subscribe_token.g.dart';

@JsonSerializable()
class GetSubscribeToken extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  GetSubscribeToken({
    required super.code,
  });
  factory GetSubscribeToken.fromJson(Map<String, dynamic> json) => _$GetSubscribeTokenFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetSubscribeTokenToJson(this);
}