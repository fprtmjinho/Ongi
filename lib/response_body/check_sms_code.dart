import '../api/api_util.dart';

@ResponseBodyGenerate(fields : [
  Field('Result?', 'data'),
])
class CheckSmsCode {}

@ResponseBodyGenerate(fields : [
  Field('bool?', 'isVerified'),
], isObject: true)
class Result {}