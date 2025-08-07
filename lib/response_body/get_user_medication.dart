import '../api/api_util.dart';

@ResponseBodyGenerate(
  fields: [
    Field('List<MedicationResponse>?', 'userMedicationList'),
    Field('String?', 'intakeTiming'),
    Field('List<String>?', 'mealTypeList'),
    Field('int?', 'remindAfterMinutes'),
  ],
)
class GetUserMedication {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'id'),
    Field('String?', 'medicationName'),
    Field('String?', 'type'),
    Field('List<String>?', 'timeList'),
  ],
  isObject: true,
)
class MedicationResponse {}
