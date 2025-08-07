import '../api/api_util.dart';

@ResponseBodyGenerate(
  fields: [Field('List<CalendarDayStatusResponse>?', 'data')],
)
class MissedScheduleByMonth {}

@ResponseBodyGenerate(
  fields: [
    Field('String?', 'date'),
    Field('bool?', 'mealMissed'),
    Field('bool?', 'medicationMissed'),
  ],
  isObject: true,
)
class CalendarDayStatusResponse {}
