import '../api/api_util.dart';

@ResponseBodyGenerate(
  fields: [
    Field('List<UpcomingScheduleResponse>?', 'data'),
    Field('bool?', 'done'),
    Field('String?', 'title'),
    Field('int?', 'currentIgnoreCnt'),
  ],
)
class ConfirmAndNextSchedule {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'scheduleId'),
    Field('String?', 'type'),
    Field('String?', 'date'),
    Field('List<LocalTime>?', 'time'),
  ],
  isObject: true,
)
class UpcomingScheduleResponse {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'hour'),
    Field('int?', 'minute'),
    Field('int?', 'second'),
    Field('int?', 'nano'),
  ],
  isObject: true,
)
class LocalTime {}
