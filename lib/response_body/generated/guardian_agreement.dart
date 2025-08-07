// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'guardian_agreement.g.dart';

@JsonSerializable()
class GuardianAgreement extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final String? data;
  ////////////////////////////////////////////////////////////////////////////

  GuardianAgreement({
    required super.code,
    required this.data,
  });
  factory GuardianAgreement.fromJson(Map<String, dynamic> json) => _$GuardianAgreementFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GuardianAgreementToJson(this);
}