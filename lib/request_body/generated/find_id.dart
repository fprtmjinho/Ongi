// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'find_id.g.dart';

@JsonSerializable()
class FindId extends RequestBody {
  ////////////////////////////////////////////////////////////////////////////
  final String phoneNumber;
  ////////////////////////////////////////////////////////////////////////////

  FindId({
    required this.phoneNumber,
  });
  factory FindId.fromJson(Map<String, dynamic> json) => _$FindIdFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$FindIdToJson(this);
}