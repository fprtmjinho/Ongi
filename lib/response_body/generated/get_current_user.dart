// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_current_user.g.dart';

@JsonSerializable()
class GetCurrentUser extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  GetCurrentUser({
    required super.code,
    required this.data,
  });
  factory GetCurrentUser.fromJson(Map<String, dynamic> json) => _$GetCurrentUserFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetCurrentUserToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final int? id;
  final String? loginId;
  final String? guardianName;
  final String? seniorName;
  final bool? isSenior;
  final bool? isGuardianServiceAgreed;
  final bool? isSeniorServiceAgreed;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.id,
    required this.loginId,
    required this.guardianName,
    required this.seniorName,
    required this.isSenior,
    required this.isGuardianServiceAgreed,
    required this.isSeniorServiceAgreed,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}