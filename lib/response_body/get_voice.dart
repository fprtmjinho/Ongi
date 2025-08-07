import '../api/api_util.dart';

@ResponseBodyGenerate(
  fields: [
    Field("Result?", "data")
  ],
)
class GetVoice {}

@ResponseBodyGenerate(
  fields: [
    Field('List<String>?', 'mealVoiceList'),
    Field('List<String>?', 'medicationVoiceList'),
  ], isObject: true
)
class Result {}