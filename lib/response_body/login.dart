import '../api/api_util.dart';

@ResponseBodyGenerate(fields : [
  Field('Result?', 'data')
])
class Login {}

@ResponseBodyGenerate(fields : [
  Field('String?', 'accessToken'),
  Field('String?', 'refreshToken'),
  Field('String?', 'mode'),
  Field('List<String>?', 'mealVoiceList'),
  Field('List<String>?', 'medicationVoiceList'),
  Field('bool?', 'isServiceAgreed'),
  Field('String?', 'guardianName'),
  Field('String?', 'seniorName'),
  Field('String?', 'alertMax')
], isObject: true)
class Result {}