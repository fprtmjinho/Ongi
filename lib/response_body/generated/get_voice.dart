// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:ongi_network/network.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ongi/response_object/export/export.gen.dart';
import 'package:ongi/response_object/export/export.dart';

part 'get_voice.g.dart';

@JsonSerializable()
class GetVoice extends ResponseBody {
  ////////////////////////////////////////////////////////////////////////////
  final Result? data;
  ////////////////////////////////////////////////////////////////////////////

  GetVoice({
    required super.code,
    required this.data,
  });
  factory GetVoice.fromJson(Map<String, dynamic> json) => _$GetVoiceFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$GetVoiceToJson(this);
}

@JsonSerializable()
class Result {
  ////////////////////////////////////////////////////////////////////////////
  final List<String>? mealVoiceList;
  final List<String>? medicationVoiceList;
  ////////////////////////////////////////////////////////////////////////////

  Result({
    required this.mealVoiceList,
    required this.medicationVoiceList,
  });
  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ResultToJson(this);
}