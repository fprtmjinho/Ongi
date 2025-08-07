// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'set_ignore_count.g.dart';

@JsonSerializable()
class SetIgnoreCount extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final int? data;
  ////////////////////////////////////////////////////////////////////////////

  SetIgnoreCount({
    required super.code,
    required this.data,
  });
  factory SetIgnoreCount.fromJson(Map<String, dynamic> json) => _$SetIgnoreCountFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SetIgnoreCountToJson(this);
}