import '../api/api_util.dart';

@ResponseBodyGenerate(
  fields: [
    Field('bool?', 'isTaken'),
    Field('String?', 'message'),
    Field('int?', 'scheduleId'),
  ],
)
class MedicationSchedules {}
