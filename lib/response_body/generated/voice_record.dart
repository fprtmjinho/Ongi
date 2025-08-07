// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'voice_record.g.dart';

@JsonSerializable()
class VoiceRecord extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  VoiceRecord({
    required super.code,
  });
  factory VoiceRecord.fromJson(Map<String, dynamic> json) => _$VoiceRecordFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$VoiceRecordToJson(this);
}