// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'token_data.g.dart';

@JsonSerializable()
class TokenData {
  ////////////////////////////////////////////////////////////////////////////
  final String accessToken;
  final String refreshToken;
  ////////////////////////////////////////////////////////////////////////////

  TokenData({
    required this.accessToken,
    required this.refreshToken,
  });
  factory TokenData.fromJson(Map<String, dynamic> json) => _$TokenDataFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TokenDataToJson(this);
}