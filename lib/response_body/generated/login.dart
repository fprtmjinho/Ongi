// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'login.g.dart';

@JsonSerializable()
class Login extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  Login({
    required super.code,
    required this.data,
  });
  factory Login.fromJson(Map<String, dynamic> json) => _$LoginFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LoginToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final String? accessToken;
  final String? refreshToken;
  final String? mode;
  final List<String>? mealVoiceList;
  final List<String>? medicationVoiceList;
  final bool? isServiceAgreed;
  final String? guardianName;
  final String? seniorName;
  final String? alertMax;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.accessToken,
    required this.refreshToken,
    required this.mode,
    required this.mealVoiceList,
    required this.medicationVoiceList,
    required this.isServiceAgreed,
    required this.guardianName,
    required this.seniorName,
    required this.alertMax,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}