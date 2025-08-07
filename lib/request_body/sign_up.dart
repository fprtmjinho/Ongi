import '../api/api_util.dart';

@RequestBodyGenerate(fields : [
  Field('String', 'loginId'),
  Field('String', 'password'),
  Field('String', 'guardianName'),
  Field('String', 'guardianPhone'),
  Field('String', 'seniorName'),
  Field('int', 'seniorAge'),
  Field('String', 'seniorPhone'),
  Field('String', 'relation'),
  Field('int', 'ignoreCnt'),
  Field('String', 'alertMax'),
  Field('bool', 'pushAgreement'),
  Field('bool', 'voiceAgreement'),
  Field('bool', 'backgroundAgreement'),
])
class SignUp {}