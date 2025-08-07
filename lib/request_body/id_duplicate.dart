import '../api/api_util.dart';

@RequestBodyGenerate(fields : [
  Field('String', 'id'),
])
class IdDuplicate {}