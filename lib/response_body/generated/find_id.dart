// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'find_id.g.dart';

@JsonSerializable()
class FindId extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final String? loginId;
  ////////////////////////////////////////////////////////////////////////////

  FindId({
    required super.code,
    required this.loginId,
  });
  factory FindId.fromJson(Map<String, dynamic> json) => _$FindIdFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$FindIdToJson(this);
}