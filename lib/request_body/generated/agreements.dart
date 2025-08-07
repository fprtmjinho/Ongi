// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'agreements.g.dart';

@JsonSerializable()
class Agreements extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final bool agreeToPersonal;
  final bool agreeToVoice;
  final bool agreeToBackground;
  final bool agreeToAll;
  ////////////////////////////////////////////////////////////////////////////

  Agreements({
    required this.agreeToPersonal,
    required this.agreeToVoice,
    required this.agreeToBackground,
    required this.agreeToAll,
  });
  factory Agreements.fromJson(Map<String, dynamic> json) => _$AgreementsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$AgreementsToJson(this);
}