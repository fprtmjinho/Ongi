import '../api/api_util.dart';

@RequestBodyGenerate(fields : [
  Field('String', 'phoneNumber'),
])
class SendSms {}