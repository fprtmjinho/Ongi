// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subscribe_push_token.g.dart';

@JsonSerializable()
class SubscribePushToken extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String registrationToken;
  final int userId;
  ////////////////////////////////////////////////////////////////////////////

  SubscribePushToken({
    required this.registrationToken,
    required this.userId,
  });
  factory SubscribePushToken.fromJson(Map<String, dynamic> json) => _$SubscribePushTokenFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SubscribePushTokenToJson(this);
}