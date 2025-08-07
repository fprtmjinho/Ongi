import '../api/api_util.dart';

@ResponseBodyGenerate(fields : [
  Field('int?', 'userId'),
  Field('String?', 'loginId')
])
class SignUp {}