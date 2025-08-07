// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'delete_voice.g.dart';

@JsonSerializable()
class DeleteVoice extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  DeleteVoice({
    required super.code,
  });
  factory DeleteVoice.fromJson(Map<String, dynamic> json) => _$DeleteVoiceFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$DeleteVoiceToJson(this);
}