import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [Field('bool', 'status'), Field('int', 'scheduleId')],
)
class UpdateTodayMealStatus {}
