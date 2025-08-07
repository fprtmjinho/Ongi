import '../api/api_util.dart';

@RequestBodyGenerate(fields : [
  Field('String', 'phoneNumber'),
  Field('String', 'code'),
])
class CheckSmsCode{}