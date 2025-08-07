import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [Field('List<MealResponse>?', 'data')])
class GetAllMeal {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'mealId'),
    Field('String?', 'mealType'),
    Field('List<LocalTime>?', 'time'),
  ],
  isObject: true,
)
class MealResponse {}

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
