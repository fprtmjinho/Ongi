// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'sign_up.g.dart';

@JsonSerializable()
class SignUp extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final int? userId;
  final String? loginId;
  ////////////////////////////////////////////////////////////////////////////

  SignUp({
    required super.code,
    required this.userId,
    required this.loginId,
  });
  factory SignUp.fromJson(Map<String, dynamic> json) => _$SignUpFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SignUpToJson(this);
}