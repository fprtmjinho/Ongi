// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'agreements.g.dart';

@JsonSerializable()
class Agreements extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  Agreements({
    required super.code,
  });
  factory Agreements.fromJson(Map<String, dynamic> json) => _$AgreementsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$AgreementsToJson(this);
}