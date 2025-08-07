import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [Field('String', 'meal_type'), Field('String', 'meal_time')],
)
class AddNewMeal {}
