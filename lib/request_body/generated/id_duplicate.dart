// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'id_duplicate.g.dart';

@JsonSerializable()
class IdDuplicate extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String id;
  ////////////////////////////////////////////////////////////////////////////

  IdDuplicate({
    required this.id,
  });
  factory IdDuplicate.fromJson(Map<String, dynamic> json) => _$IdDuplicateFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$IdDuplicateToJson(this);
}