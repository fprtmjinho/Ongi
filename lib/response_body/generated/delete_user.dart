// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'delete_user.g.dart';

@JsonSerializable()
class DeleteUser extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final String? data;
  ////////////////////////////////////////////////////////////////////////////

  DeleteUser({
    required super.code,
    required this.data,
  });
  factory DeleteUser.fromJson(Map<String, dynamic> json) => _$DeleteUserFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$DeleteUserToJson(this);
}