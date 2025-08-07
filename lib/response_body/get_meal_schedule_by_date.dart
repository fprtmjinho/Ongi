import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [Field('List<MealScheduleResponse>?', 'data')])
class GetMealScheduleByDate {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'scheduleId'),
    Field('String?', 'mealScheduleDate'),
    Field('List<LocalTime>?', 'mealScheduleTime'),
    Field('bool?', 'status'),
    Field('int?', 'mealId'),
  ],
  isObject: true,
)
class MealScheduleResponse {}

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
