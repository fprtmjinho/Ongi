import '../api/api_util.dart';

@ResponseBodyGenerate(fields : [
  Field('String?', 'newAccessToken'),
])
class ReissueToken {}