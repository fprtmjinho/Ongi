// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'reissue_token.g.dart';

@JsonSerializable()
class ReissueToken extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final String? newAccessToken;
  ////////////////////////////////////////////////////////////////////////////

  ReissueToken({
    required super.code,
    required this.newAccessToken,
  });
  factory ReissueToken.fromJson(Map<String, dynamic> json) => _$ReissueTokenFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ReissueTokenToJson(this);
}