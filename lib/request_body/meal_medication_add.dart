import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('String', 'medicationName'),
    Field('String', 'intakeTiming'),
    Field('List<String>', 'mealTypeList'),
    Field('int', 'remindAfterMinutes'),
  ],
)
class MealMedicationAdd {}
