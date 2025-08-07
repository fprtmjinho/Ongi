// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'password_change.g.dart';

@JsonSerializable()
class PasswordChange extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String id;
  final String password;
  ////////////////////////////////////////////////////////////////////////////

  PasswordChange({
    required this.id,
    required this.password,
  });
  factory PasswordChange.fromJson(Map<String, dynamic> json) => _$PasswordChangeFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$PasswordChangeToJson(this);
}