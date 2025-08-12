import '../api/api_util.dart';

@RequestBodyGenerate(fields : [
  Field('String', 'reason'),
])
class DenyNotification{}