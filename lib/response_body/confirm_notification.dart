import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [Field('Result?', 'data')])
class ConfirmNotification {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'scheduleId'),
    Field('String?', 'type'),
    Field('DateTime?', 'date'),
    Field('String?', 'time'),
    Field('bool?', 'done'),
    Field('String?', 'title'),
    Field('int?', 'currentIgnoreCnt'),
  ],
  isObject: true,
)
class Result {}
