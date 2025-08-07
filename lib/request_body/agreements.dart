import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('bool', 'agreeToPersonal'),
    Field('bool', 'agreeToVoice'),
    Field('bool', 'agreeToBackground'),
    Field('bool', 'agreeToAll')
  ],
)
class Agreements {}