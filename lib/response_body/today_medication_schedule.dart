import '../api/api_util.dart';

@ResponseBodyGenerate(
  fields: [
    Field('List<MedicationResponse>?', 'userMedicationScheduleList'),
    Field('String?', 'intakeTiming'),
    Field('List<String>?', 'mealTypeList'),
    Field('int?', 'remindAfterMinutes'),
  ],
)
class TodayMedicationSchedule {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'scheduleId'),
    Field('String?', 'checkDate'),
    Field('String?', 'medicationName'),
    Field('List<MedicationTimeResponse>?', 'medicationTime'),
    Field('bool?', 'isTaken'),
  ],
  isObject: true,
)
class MedicationResponse {}

@ResponseBodyGenerate(
  fields: [
    Field('int?', 'hour'),
    Field('int?', 'minute'),
    Field('int?', 'second'),
    Field('int?', 'nano'),
  ],
  isObject: true,
)
class MedicationTimeResponse {}
