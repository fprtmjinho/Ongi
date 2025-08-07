import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [Field('Result?', 'data')])
class GetCurrentUser {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'id'),
    Field('String?', 'loginId'),
    Field('String?', 'guardianName'),
    Field('String?', 'seniorName'),
    Field('bool?', 'isSenior'),
    Field('bool?', 'isGuardianServiceAgreed'),
    Field('bool?', 'isSeniorServiceAgreed'),
  ],
  isObject: true,
)
class Result {}