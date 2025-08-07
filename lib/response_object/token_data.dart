import '../api/api_util.dart';

@ResponseObjectGenerate(fields : [
  Field('String', 'accessToken'),
  Field('String', 'refreshToken'),
])
class TokenData {}