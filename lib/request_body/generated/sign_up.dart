// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sign_up.g.dart';

@JsonSerializable()
class SignUp extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String loginId;
  final String password;
  final String guardianName;
  final String guardianPhone;
  final String seniorName;
  final int seniorAge;
  final String seniorPhone;
  final String relation;
  final int ignoreCnt;
  final String alertMax;
  final bool pushAgreement;
  final bool voiceAgreement;
  final bool backgroundAgreement;
  ////////////////////////////////////////////////////////////////////////////

  SignUp({
    required this.loginId,
    required this.password,
    required this.guardianName,
    required this.guardianPhone,
    required this.seniorName,
    required this.seniorAge,
    required this.seniorPhone,
    required this.relation,
    required this.ignoreCnt,
    required this.alertMax,
    required this.pushAgreement,
    required this.voiceAgreement,
    required this.backgroundAgreement,
  });
  factory SignUp.fromJson(Map<String, dynamic> json) => _$SignUpFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SignUpToJson(this);
}