import '../api/api_util.dart';

@ResponseBodyGenerate(
  fields: [Field('List<UpdateMealScheduleResponse>?', 'data')],
)
class UpdateTodayMealStatus {}

@ResponseBodyGenerate(
  fields: [Field('int?', 'mealScheduleId'), Field('String?', 'message')],
  isObject: true,
)
class UpdateMealScheduleResponse {}
