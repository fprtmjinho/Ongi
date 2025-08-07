import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('String', 'medicationName'),
    Field('String', 'intakeTiming'),
    Field('List<String>', 'mealTypes'),
    Field('int', 'remindAfterMinutes'),
    Field('int', 'medicationScheduleId'),
  ],
)
class MealMedicationFix {}
