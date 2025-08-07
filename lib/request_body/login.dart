import '../api/api_util.dart';

@RequestBodyGenerate(fields : [
  Field('String', 'id'),
  Field('String', 'password'),
  Field('String', 'mode')
])
class Login {}