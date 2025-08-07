import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [
  Field('int?', 'mealId'),
  Field('String?', 'message')
])
class AddNewMeal {}
