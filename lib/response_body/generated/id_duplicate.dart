// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'id_duplicate.g.dart';

@JsonSerializable()
class IdDuplicate extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  IdDuplicate({
    required super.code,
    required this.data,
  });
  factory IdDuplicate.fromJson(Map<String, dynamic> json) => _$IdDuplicateFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$IdDuplicateToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final bool? isDuplicate;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.isDuplicate,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}