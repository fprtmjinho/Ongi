import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [Field('String', 'registrationToken'), Field('int', 'userId')],
)
class SubscribePushToken {}
