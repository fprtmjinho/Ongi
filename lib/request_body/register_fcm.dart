import '../api/api_util.dart';

@RequestBodyGenerate(fields : [
  Field('String', 'token'),
  Field('String', 'platform'),
  Field('String', 'deviceId')
])
class RegisterFcm {}