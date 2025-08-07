// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login.g.dart';

@JsonSerializable()
class Login extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String id;
  final String password;
  final String mode;
  ////////////////////////////////////////////////////////////////////////////

  Login({
    required this.id,
    required this.password,
    required this.mode,
  });
  factory Login.fromJson(Map<String, dynamic> json) => _$LoginFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LoginToJson(this);
}