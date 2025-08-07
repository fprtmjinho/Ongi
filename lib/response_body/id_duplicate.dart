import '../api/api_util.dart';

@ResponseBodyGenerate(fields : [
  Field('Result?', 'data'),
])
class IdDuplicate {}

@ResponseBodyGenerate(fields : [
  Field('bool?', 'isDuplicate'),
], isObject: true)
class Result {}