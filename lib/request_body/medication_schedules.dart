import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('bool', 'isTaken'),
    Field('String', 'reason'),
    Field('int', 'remindAfterMinutes'),
  ],
)
class MedicationSchedules {}
