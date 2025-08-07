import '../api/api_util.dart';

@ResponseBodyGenerate(fields : [
  Field('String?', 'loginId'),
])
class FindId {}