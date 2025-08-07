// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_subscribe_token.g.dart';

@JsonSerializable()
class GetSubscribeToken extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String body;
  final String title;
  final int userId;
  ////////////////////////////////////////////////////////////////////////////

  GetSubscribeToken({
    required this.body,
    required this.title,
    required this.userId,
  });
  factory GetSubscribeToken.fromJson(Map<String, dynamic> json) => _$GetSubscribeTokenFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetSubscribeTokenToJson(this);
}